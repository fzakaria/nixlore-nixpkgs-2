From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nestedtext: init at 1.2
Date: Fri, 06 Nov 2020 00:04:54 +0000
Message-ID: <101109.rc518444865@nixpkgs.nixlore.dev>
In-Reply-To: <101109.rc514843690@nixpkgs.nixlore.dev>
References: <101109@nixpkgs.nixlore.dev> <101109.rc514843690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101109#discussion_r518444865
X-GitHub-Login: jeremyschlatter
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

Resolved. There are apparently no tests in the copy on PyPI, but the source on GitHub comes with a lot of tests, which are now running and passing.
