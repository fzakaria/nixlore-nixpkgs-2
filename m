From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Mon, 24 Jan 2022 23:57:16 +0000
Message-ID: <140889.rc791247090@nixpkgs.nixlore.dev>
In-Reply-To: <140889.rc787874731@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.rc787874731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r791247090
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pari-jupyter/default.nix b/pkgs/development/python-modules/pari-jupyter/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ readline pari ];
> +
> +  propagatedBuildInputs = [
> +    ipykernel
> +    cython
> +  ];
> +
> +  doCheck = false;

I just dropped this commit. We can re-add it later if needed.
