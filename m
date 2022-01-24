From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add `system.build.`{`toplevel`,`installBootLoader`}, improve error message
Date: Mon, 24 Jan 2022 14:05:57 +0000
Message-ID: <156503.rc790775057@nixpkgs.nixlore.dev>
In-Reply-To: <156503.rc790742365@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev> <156503.rc790742365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503#discussion_r790775057
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -139,21 +137,13 @@ in
>  
>  {
>    imports = [
> +    ../build.nix

That would work, but only as long as `top-level` isn't used independently of `module-list.nix`.
Other than that it makes no practical difference.
