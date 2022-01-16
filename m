From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httpagentparser: init at 1.9.1
Date: Sun, 16 Jan 2022 14:48:11 +0000
Message-ID: <155217.rc785452163@nixpkgs.nixlore.dev>
In-Reply-To: <155217.patch.bc53afc57441@nixpkgs.nixlore.dev>
References: <155217@nixpkgs.nixlore.dev> <155217.patch.bc53afc57441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155217#discussion_r785452163
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpagentparser/default.nix b/pkgs/development/python-modules/httpagentparser/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "73Y9MZk912GCWs7myLNL4yuVzxZ10cc8PNNfnlKDGyY=";
> +  };
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  # PyPi version does not include test directory

Perhaps upstream starts to tag the source.

https://github.com/shon/httpagentparser/issues/88
