From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncinotify: init at 4.0.1
Date: Fri, 30 Jun 2023 10:42:48 +0000
Message-ID: <228295.rc1247725076@nixpkgs.nixlore.dev>
In-Reply-To: <228295.rc1205955158@nixpkgs.nixlore.dev>
References: <228295@nixpkgs.nixlore.dev> <228295.rc1205955158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228295#discussion_r1247725076
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncinotify/default.nix b/pkgs/development/python-modules/asyncinotify/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "Taywee";
> +    repo = "asyncinotify";
> +    rev = "v${version}";
> +    hash = "sha256-DMRuj16KjO+0uAB33UCVPdUiQGzri1b/z9KVqQYp2Po=";
> +  };
> +
> +  checkPhase = ''
> +    ${python.interpreter} ${src}/test.py

Applies and import check added.
