From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kime: 2.5.6 -> 3.0.2
Date: Sun, 22 Jan 2023 15:40:30 +0000
Message-ID: <211937.rc1083477953@nixpkgs.nixlore.dev>
In-Reply-To: <211937.patch.7d48afab8491@nixpkgs.nixlore.dev>
References: <211937@nixpkgs.nixlore.dev> <211937.patch.7d48afab8491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211937#discussion_r1083477953
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/kime.nix b/nixos/modules/i18n/input-method/kime.nix
> @@ -2,33 +2,32 @@
>  with lib;
>  let
>    cfg = config.i18n.inputMethod.kime;
> -  yamlFormat = pkgs.formats.yaml { };

this is a bit of a step back. the module was pretty close to [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) options, if your intent was mostly to add checks for a few options the methods outlined in the RFC would be much better.
