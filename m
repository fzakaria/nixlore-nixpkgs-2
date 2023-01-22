From: "damhiya" <damhiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kime: 2.5.6 -> 3.0.2
Date: Sun, 22 Jan 2023 17:32:03 +0000
Message-ID: <211937.rc1083511273@nixpkgs.nixlore.dev>
In-Reply-To: <211937.rc1083477953@nixpkgs.nixlore.dev>
References: <211937@nixpkgs.nixlore.dev> <211937.rc1083477953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211937#discussion_r1083511273
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/kime.nix b/nixos/modules/i18n/input-method/kime.nix
> @@ -2,33 +2,32 @@
>  with lib;
>  let
>    cfg = config.i18n.inputMethod.kime;
> -  yamlFormat = pkgs.formats.yaml { };

Thank you pennae. I fixed it according to RFC42.
