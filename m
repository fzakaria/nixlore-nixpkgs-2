From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify failing to build when updating
Date: Fri, 10 Mar 2023 11:06:40 +0000
Message-ID: <216649.c1463643945@nixpkgs.nixlore.dev>
In-Reply-To: <216649@nixpkgs.nixlore.dev>
References: <216649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216649#issuecomment-1463643945
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~It seems to have been fixed somehow, the problem no longer occurs on `nixos-unstable`, I suggest we close this issue.~

Edit: Actually now the package correctly builds, but crashes at runtime:
```
$ spotify
spotify: /nix/store/abzvwn848183785pf9jgpn5q0nlpgm54-curl-7.88.0/lib/libcurl-gnutls.so.4: no version information available (required by spotify)
/nix/store/vv6nz1i4nh0wzw1d5yr4h0qk43skwgwg-spotify-1.1.84.716.gc5f8b819/share/spotify/.spotify-wrapped: /nix/store/abzvwn848183785pf9jgpn5q0nlpgm54-curl-7.88.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/vv6nz1i4nh0wzw1d5yr4h0qk43skwgwg-spotify-1.1.84.716.gc5f8b819/share/spotify/.spotify-wrapped)
/nix/store/vv6nz1i4nh0wzw1d5yr4h0qk43skwgwg-spotify-1.1.84.716.gc5f8b819/share/spotify/.spotify-wrapped: /nix/store/abzvwn848183785pf9jgpn5q0nlpgm54-curl-7.88.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/vv6nz1i4nh0wzw1d5yr4h0qk43skwgwg-spotify-1.1.84.716.gc5f8b819/share/spotify/.spotify-wrapped)
/proc/self/exe: /nix/store/abzvwn848183785pf9jgpn5q0nlpgm54-curl-7.88.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
```

Edit 2: Actually, after rebooting, I still get this error when launching from the CLI, but the app starts nonetheless.

So... I guess we can close the issue?
