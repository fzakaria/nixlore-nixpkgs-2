From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmldiff: add dependency and change buildInputs to propagatedBuildInputs
Date: Fri, 13 May 2022 19:05:43 +0000
Message-ID: <172839.rc872703170@nixpkgs.nixlore.dev>
In-Reply-To: <172839.patch.15eb3688290c@nixpkgs.nixlore.dev>
References: <172839@nixpkgs.nixlore.dev> <172839.patch.15eb3688290c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172839#discussion_r872703170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xml/xmldiff/default.nix b/pkgs/tools/text/xml/xmldiff/default.nix
> @@ -16,9 +17,13 @@ buildPythonApplication rec {
>      hash = "sha256-xqudHYfwOce2C0pcFzId0JDIIC6R5bllmVKsH+CvTdE=";
>    };
>  
> -  buildInputs = [
> +  # ModuleNotFoundError: No module named 'lxml'
> +  # ModuleNotFoundError: No module named 'six'
> +  # ModuleNotFoundError: No module named 'pkg_resources'

```suggestion
```
