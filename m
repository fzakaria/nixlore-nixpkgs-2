From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyvows: init at 3.0.0
Date: Wed, 21 Sep 2022 08:11:29 +0000
Message-ID: <192081.rc976182434@nixpkgs.nixlore.dev>
In-Reply-To: <192081.patch.add622aa3c47@nixpkgs.nixlore.dev>
References: <192081@nixpkgs.nixlore.dev> <192081.patch.add622aa3c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192081#discussion_r976182434
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvows/default.nix b/pkgs/development/python-modules/pyvows/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-2+4umWLNkbFlCpfFwX0FA2N0zOZhst/YM4ozBfXoaMI=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    gevent
> +    preggy
> +  ];
> +

Could you please add `checkInputs = [ pytestCheckHook ];` to enforce running tests
