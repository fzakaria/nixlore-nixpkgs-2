From: "bmilanov" <bmilanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Mon, 06 Jul 2020 17:52:28 +0000
Message-ID: <91634.rc450386373@nixpkgs.nixlore.dev>
In-Reply-To: <91634.rc448773612@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev> <91634.rc448773612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#discussion_r450386373
X-GitHub-Login: bmilanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  libusb1,
> +  libzip,
> +  openssl,
> +  pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname   = "nxpmicro-mfgtools";

Hi, thanks for all the feedback!

I am not sure which way's better.

Usually I would add the "nxpmicro-" as I don't know how many mfgtools can pop up in the future (doubt there will be any more), with the assumption that adding "namespaces" later would be harder. I am really tempted to make it only "mfgtools" as it's less text to write.

Your call. I can amend the commit based on what you decide.
