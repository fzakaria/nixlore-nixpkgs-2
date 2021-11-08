From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkov: 2.0.549 -> 2.0.554
Date: Mon, 08 Nov 2021 09:38:06 +0000
Message-ID: <145045.rc744548969@nixpkgs.nixlore.dev>
In-Reply-To: <145045.patch.4a6977ef2aa2@nixpkgs.nixlore.dev>
References: <145045@nixpkgs.nixlore.dev> <145045.patch.4a6977ef2aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145045#discussion_r744548969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
> @@ -56,15 +56,15 @@ with py.pkgs;
>  
>  buildPythonApplication rec {
>    pname = "checkov";
> -  version = "2.0.549";
> +  version = "2.0.554";
>  
>    disabled = python3.pythonOlder "3.7";

```suggestion
```
python3 should now always be above 3.7.
