From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-xcaplib: init at 2.0.1
Date: Tue, 11 Oct 2022 21:14:17 +0000
Message-ID: <188021.rc992784338@nixpkgs.nixlore.dev>
In-Reply-To: <188021.patch.59c14956a28a@nixpkgs.nixlore.dev>
References: <188021@nixpkgs.nixlore.dev> <188021.patch.59c14956a28a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188021#discussion_r992784338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-xcaplib/default.nix b/pkgs/development/python-modules/python3-xcaplib/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  propagatedBuildInputs = [
> +    gevent
> +    lxml
> +    python3-application
> +    python3-eventlib
> +    twisted
> +  ];
> +

tests are missing https://github.com/AGProjects/python3-xcaplib/tree/master/test
