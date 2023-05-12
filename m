From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.0.265 -> 0.0.267
Date: Fri, 12 May 2023 20:52:30 +0000
Message-ID: <231515.rc1192784750@nixpkgs.nixlore.dev>
In-Reply-To: <231515.rc1192782403@nixpkgs.nixlore.dev>
References: <231515@nixpkgs.nixlore.dev> <231515.rc1192782403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231515#discussion_r1192784750
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
> @@ -1,33 +1,45 @@
> [...]
> +  version = "0.0.267";
>  
>    src = fetchFromGitHub {
>      owner = "charliermarsh";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-b45kPvN2yILZBvP8eSNfWD6gpinwi9RsvmonRGYj0cI=";
> +    hash = "sha256-0FMIjASw1DNJG0+4ERXTc6MKekOogSL5LsnEHZZNOYQ=";

not sure how that happened, there might have been a retag

this should be fixed now
