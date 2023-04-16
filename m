From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydruid: init at 0.6.5
Date: Sun, 16 Apr 2023 13:40:56 +0000
Message-ID: <226256.rc1167927079@nixpkgs.nixlore.dev>
In-Reply-To: <226256.rc1167926185@nixpkgs.nixlore.dev>
References: <226256@nixpkgs.nixlore.dev> <226256.rc1167926185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226256#discussion_r1167927079
X-GitHub-Login: mweinelt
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

In which case you should also watch out for skipped tests.
