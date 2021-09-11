From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] python39Packages.python-openstackclient: init at 5.6.0
Date: Sat, 11 Sep 2021 14:00:23 +0000
Message-ID: <137368.rc706616740@nixpkgs.nixlore.dev>
In-Reply-To: <137368.patch.bb915c3840b0@nixpkgs.nixlore.dev>
References: <137368@nixpkgs.nixlore.dev> <137368.patch.bb915c3840b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137368#discussion_r706616740
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debtcollector/default.nix b/pkgs/development/python-modules/debtcollector/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "c7a9fac814ab5904e23905516b18356cc907e7d27c05da58d37103f001967846";
> +  };
> +
> +  nativeBuildInputs = [ pbr ];
> +
> +  propagatedBuildInputs = [ six wrapt ];
> +
> +  doCheck = false;

Would be nice to leave a small comment explaining the need for the recursion-free test-running technique when we do this.
