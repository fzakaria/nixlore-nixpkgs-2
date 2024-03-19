From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify cannot add local file
Date: Tue, 19 Mar 2024 20:52:55 +0000
Message-ID: <120070.c2008110639@nixpkgs.nixlore.dev>
In-Reply-To: <120070@nixpkgs.nixlore.dev>
References: <120070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120070#issuecomment-2008110639
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same issue as OP when clicking the `ADD A SOURCE` button

```bash
➜  ~ spotify
/home/leon/.nix-profile/bin/spotify: /nix/store/78avj53r2gfxdp141kj7cymbzsdnsjpl-curl-8.6.0/lib/libcurl-gnutls.so.4: no version information available (required by /home/leon/.nix-profile/bin/spotify)
/nix/store/yzbh0fbhy957whanxw0bd49y7dfv7v1c-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/78avj53r2gfxdp141kj7cymbzsdnsjpl-curl-8.6.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/yzbh0fbhy957whanxw0bd49y7dfv7v1c-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)
/nix/store/yzbh0fbhy957whanxw0bd49y7dfv7v1c-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/78avj53r2gfxdp141kj7cymbzsdnsjpl-curl-8.6.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/yzbh0fbhy957whanxw0bd49y7dfv7v1c-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)

(spotify:3442): Gtk-WARNING **: 21:46:55.501: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
/proc/self/exe: /nix/store/78avj53r2gfxdp141kj7cymbzsdnsjpl-curl-8.6.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)

(spotify:3442): GLib-GIO-CRITICAL **: 21:46:55.652: g_settings_schema_source_lookup: assertion 'source != NULL' failed

(spotify:3442): GLib-GIO-ERROR **: 21:47:31.136: No GSettings schemas are installed on the system
[1]    3442 trace trap (core dumped)  spotify
```

I also tried this on EndeavourOS with the same version of spotify and there it works flawlessly. So I think this is actually a nixpkgs problem and not something upstream related. 

Maybe the issue can be reopened?
