From: "cherryblossom000" <cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: change sha256 to hash and don't use pname
Date: Thu, 08 Jun 2023 00:06:39 +0000
Message-ID: <236215.rc1222294624@nixpkgs.nixlore.dev>
In-Reply-To: <236215.rc1221973409@nixpkgs.nixlore.dev>
References: <236215@nixpkgs.nixlore.dev> <236215.rc1221973409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236215#discussion_r1222294624
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spicetify-cli/default.nix b/pkgs/applications/misc/spicetify-cli/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  buildGoModule rec {
>    pname = "spicetify-cli";
> -  version = "2.19.0";
> +  version = "2.20.0";
>  
>    src = fetchFromGitHub {
>      owner = "spicetify";
>      repo = pname;

Is there a new guideline I’ve missed about this?
