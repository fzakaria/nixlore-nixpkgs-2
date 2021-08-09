From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.5.3 -> 1.6.1
Date: Mon, 09 Aug 2021 21:20:20 +0000
Message-ID: <132164.rc685529205@nixpkgs.nixlore.dev>
In-Reply-To: <132164.patch.11c9e2b985d6@nixpkgs.nixlore.dev>
References: <132164@nixpkgs.nixlore.dev> <132164.patch.11c9e2b985d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132164#discussion_r685529205
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zipstream-new/default.nix b/pkgs/development/python-modules/zipstream-new/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0xhw24zhibmyypcdbmvql02jcf3npisb29lx71w1drcl3ccgwcdh";
> +  };
> +
> +  # No tests in PyPI archive
> +  doCheck = false;
> +
> +  meta = with lib; {

Add yourself to the maintainers, if you don't mind.
