From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ipyniivue: init at 1.0.2
Date: Mon, 01 May 2023 20:34:35 +0000
Message-ID: <229346.rc1181871423@nixpkgs.nixlore.dev>
In-Reply-To: <229346.patch.57cc5abf4afb@nixpkgs.nixlore.dev>
References: <229346@nixpkgs.nixlore.dev> <229346.patch.57cc5abf4afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229346#discussion_r1181871423
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-ui-poll/default.nix b/pkgs/development/python-modules/jupyter-ui-poll/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Kirill888";
> +    repo = "jupyter-ui-poll";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-DWZFvzx0aNTmf1x8Rq19OT0PFRxdpKefWYFh8C116Fw";
> +  };
> +

According to [`setup.cfg`](https://github.com/Kirill888/jupyter-ui-poll/blob/v0.2.2/setup.cfg#L35-L36). Interesting that didn't lead to a failure.

```suggestion
  nativeBuildInputs = [ setuptools ];
```
