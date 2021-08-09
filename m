From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.5.3 -> 1.6.1
Date: Mon, 09 Aug 2021 21:20:05 +0000
Message-ID: <132164.rc685529083@nixpkgs.nixlore.dev>
In-Reply-To: <132164.patch.11c9e2b985d6@nixpkgs.nixlore.dev>
References: <132164@nixpkgs.nixlore.dev> <132164.patch.11c9e2b985d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132164#discussion_r685529083
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zipstream-new/default.nix b/pkgs/development/python-modules/zipstream-new/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0xhw24zhibmyypcdbmvql02jcf3npisb29lx71w1drcl3ccgwcdh";
> +  };
> +
> +  # No tests in PyPI archive
> +  doCheck = false;

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck
