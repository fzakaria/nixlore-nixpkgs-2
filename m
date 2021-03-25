From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.solaredge: init at 0.0.4
Date: Thu, 25 Mar 2021 00:04:10 +0000
Message-ID: <117534.rc600952959@nixpkgs.nixlore.dev>
In-Reply-To: <117534.patch.7a09d09030c1@nixpkgs.nixlore.dev>
References: <117534@nixpkgs.nixlore.dev> <117534.patch.7a09d09030c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117534#discussion_r600952959
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solaredge/default.nix b/pkgs/development/python-modules/solaredge/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0q4gib0l3qnlpncg84ki027vr1apjlr47vd6845rpk7zkm8lqgfz";
> +  };
> +
> +  propagatedBuildInputs = [
> +    python-dateutil

Where did you find this dependency? I can't find it in the *only* commit in this repo: https://github.com/bertouttier/solaredge/commit/2c94b38527374b0abd088e2819455b332bc5153a.patch.
