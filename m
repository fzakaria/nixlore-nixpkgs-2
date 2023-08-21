From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Mon, 21 Aug 2023 13:42:15 +0000
Message-ID: <250349.rc1300130980@nixpkgs.nixlore.dev>
In-Reply-To: <250349@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1300130980
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
> @@ -2,31 +2,31 @@
> [...]
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner = "bambinos";
> -    repo = pname;
> +    repo = "bambi";

See above.
