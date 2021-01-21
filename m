From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.1.5 -> 0.2.0 with init of callaudiod and feedbackd
Date: Thu, 21 Jan 2021 21:24:32 +0000
Message-ID: <107681.rc562206463@nixpkgs.nixlore.dev>
In-Reply-To: <107681.patch.51bcc5408f04@nixpkgs.nixlore.dev>
References: <107681@nixpkgs.nixlore.dev> <107681.patch.51bcc5408f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107681#discussion_r562206463
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/callaudiod/default.nix b/pkgs/applications/audio/callaudiod/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [
> +    alsaLib
> +    libpulseaudio
> +    glib
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "a daemon for dealing with audio routing during phone calls";

```suggestion
    description = "Daemon for dealing with audio routing during phone calls";
```

meta.description should:

    Be capitalized.

that's what fedora uses and i think it makes sense to have the same description across distros, like the package names should also be the same

https://repology.org/project/callaudiod/packages
