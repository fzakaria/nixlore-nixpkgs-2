From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m-cli: 0.2.5 -> 0.3.0
Date: Wed, 30 Mar 2022 00:19:48 +0000
Message-ID: <166172.rc838008370@nixpkgs.nixlore.dev>
In-Reply-To: <166172.patch.9683aa44a2f3@nixpkgs.nixlore.dev>
References: <166172@nixpkgs.nixlore.dev> <166172.patch.9683aa44a2f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166172#discussion_r838008370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/m-cli/default.nix b/pkgs/os-specific/darwin/m-cli/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    pname = "m-cli";
> -  version = "0.2.5";
> +  version = "0.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "rgcr";
> -    repo = "m-cli";
> +    repo = pname;

FYI I am not a fan of this because when pname gets normalized in python this can silently mess things up.
