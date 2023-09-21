From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add (pybktree and) umi_tools
Date: Thu, 21 Sep 2023 23:20:53 +0000
Message-ID: <197920.rc1333690850@nixpkgs.nixlore.dev>
In-Reply-To: <197920.patch.479d26de34d1@nixpkgs.nixlore.dev>
References: <197920@nixpkgs.nixlore.dev> <197920.patch.479d26de34d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197920#discussion_r1333690850
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybktree/default.nix b/pkgs/development/python-modules/pybktree/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "pybktree";
> +  version = "1.1";
> +
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "tar.gz";

Isn't this standard?
```suggestion
```
