From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox2netshot: init at 0.1.12
Date: Thu, 08 Jun 2023 17:23:51 +0000
Message-ID: <236116.rc1223345944@nixpkgs.nixlore.dev>
In-Reply-To: <236116.rc1223312038@nixpkgs.nixlore.dev>
References: <236116@nixpkgs.nixlore.dev> <236116.rc1223312038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236116#discussion_r1223345944
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/netbox2netshot/default.nix b/pkgs/tools/admin/netbox2netshot/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "netbox2netshot";
> +  version = "0.1.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "scaleway";
> +    repo = pname;

see this thread: https://github.com/NixOS/nixpkgs/pull/236604#discussion_r1222739691
