From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox2netshot: init at 0.1.12
Date: Thu, 15 Jun 2023 17:02:11 +0000
Message-ID: <236116.rc1231316826@nixpkgs.nixlore.dev>
In-Reply-To: <236116.rc1223312038@nixpkgs.nixlore.dev>
References: <236116@nixpkgs.nixlore.dev> <236116.rc1223312038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236116#discussion_r1231316826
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

I already asked for such things, and there are none. I think this is something we should work during holidays. We should settle down in a document all the rules a contribution should follow.
It's not going to be easy, but we can try.
