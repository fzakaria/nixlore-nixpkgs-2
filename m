From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add (pybktree and) umi_tools
Date: Tue, 05 Sep 2023 21:29:03 +0000
Message-ID: <197920.rc1316426326@nixpkgs.nixlore.dev>
In-Reply-To: <197920.patch.479d26de34d1@nixpkgs.nixlore.dev>
References: <197920@nixpkgs.nixlore.dev> <197920.patch.479d26de34d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197920#discussion_r1316426326
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybktree/default.nix b/pkgs/development/python-modules/pybktree/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.1";
> +
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "tar.gz";
> +    sha256 = "0asd2lw9c5l5wi4z24k7gkhlprpdkcvs8d94szk56x9xvmy07h7f";

please use the new hash format (`hash = "sha256-xyz....";`)
