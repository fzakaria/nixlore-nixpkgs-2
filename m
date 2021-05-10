From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycflow2dot: init at 0.2.3
Date: Mon, 10 May 2021 23:24:56 +0000
Message-ID: <122307.rc629744492@nixpkgs.nixlore.dev>
In-Reply-To: <122307.rc629730709@nixpkgs.nixlore.dev>
References: <122307@nixpkgs.nixlore.dev> <122307.rc629730709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122307#discussion_r629744492
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycflow2dot/default.nix b/pkgs/development/python-modules/pycflow2dot/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, fetchPypi
> +, cflow
> +, graphviz
> +, pydot
> +, networkx
> +, which
> +
> +, nose

this separation is an intentional grouping
particularly because i'm not sure nose is needed, it is a semantically separate input
is this a significant deviation from accepted style?
