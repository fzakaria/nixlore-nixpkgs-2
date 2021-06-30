From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: remove implicit profiles/all-hardware
Date: Wed, 30 Jun 2021 06:01:09 +0000
Message-ID: <128532.rc661153853@nixpkgs.nixlore.dev>
In-Reply-To: <128532.rc661075181@nixpkgs.nixlore.dev>
References: <128532@nixpkgs.nixlore.dev> <128532.rc661075181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128532#discussion_r661153853
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -1,6 +1,7 @@
>  { config, ... }:
>  {
>    imports = [
> +    ../../profiles/all-hardware.nix

No good reason, it just felt bad to not limit the impact of this change.
