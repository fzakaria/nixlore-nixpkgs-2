From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydruid: init at 0.6.5
Date: Sun, 16 Apr 2023 13:38:55 +0000
Message-ID: <226256.rc1167926742@nixpkgs.nixlore.dev>
In-Reply-To: <226256.rc1167926185@nixpkgs.nixlore.dev>
References: <226256@nixpkgs.nixlore.dev> <226256.rc1167926185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226256#discussion_r1167926742
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydruid/default.nix b/pkgs/development/python-modules/pydruid/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    sqlalchemy
> +    tornado
> +    pandas
> +    pycurl
> +  ];

Roger that. I just included optional dependencies until the tests passed.
