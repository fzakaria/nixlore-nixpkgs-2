From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nestedtext: init at 1.2
Date: Tue, 03 Nov 2020 12:57:07 +0000
Message-ID: <101109.rc516646281@nixpkgs.nixlore.dev>
In-Reply-To: <101109.rc514843690@nixpkgs.nixlore.dev>
References: <101109@nixpkgs.nixlore.dev> <101109.rc514843690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101109#discussion_r516646281
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inform/default.nix b/pkgs/development/python-modules/inform/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0dvc5klbnbryrvspp45nmlg02g40j7xspcz7lqsm0c0dj0z29zdz";
> +  };
> +
> +  propagatedBuildInputs = [ arrow six ];
> +

Is this solved?
