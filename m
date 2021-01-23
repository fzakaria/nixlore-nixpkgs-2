From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-secrets: 0.12.4 -> 0.14.3
Date: Sat, 23 Jan 2021 22:47:37 +0000
Message-ID: <107820.rc563208762@nixpkgs.nixlore.dev>
In-Reply-To: <107820.patch.b5ce0eaa831f@nixpkgs.nixlore.dev>
References: <107820@nixpkgs.nixlore.dev> <107820.patch.b5ce0eaa831f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107820#discussion_r563208762
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detect-secrets/default.nix b/pkgs/development/tools/detect-secrets/default.nix
> @@ -1,29 +1,52 @@
> [...]
>  
>  buildPythonApplication rec {
>    pname = "detect-secrets";
> -  version = "0.12.4";
> +  version = "0.14.3";
> +  disable = isPy27;
>  
> -  # PyPI tarball doesn't ship tests

please, don't remove this comment, it refers about why we don't use the usual `fetchPypi` for fetching the source
