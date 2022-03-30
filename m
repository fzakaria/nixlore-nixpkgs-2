From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m-cli: 0.2.5 -> 0.3.0
Date: Wed, 30 Mar 2022 00:20:44 +0000
Message-ID: <166172.rc838008700@nixpkgs.nixlore.dev>
In-Reply-To: <166172.rc838008370@nixpkgs.nixlore.dev>
References: <166172@nixpkgs.nixlore.dev> <166172.rc838008370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166172#discussion_r838008700
X-GitHub-Login: malob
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

Noted.
