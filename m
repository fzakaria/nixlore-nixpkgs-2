From: "GregorySchwartz" <GregorySchwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macs2: init at 2.2.6
Date: Fri, 09 Apr 2021 19:41:20 +0000
Message-ID: <118610.rc610866494@nixpkgs.nixlore.dev>
In-Reply-To: <118610.rc610235001@nixpkgs.nixlore.dev>
References: <118610@nixpkgs.nixlore.dev> <118610.rc610235001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118610#discussion_r610866494
X-GitHub-Login: GregorySchwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/MACS2/default.nix b/pkgs/applications/science/biology/MACS2/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    src = python3.pkgs.fetchPypi {
> +      inherit version;
> +      inherit pname;
> +      sha256 = "1rcxj943kgzs746f5jrb72x1cp4v50rk3qmad0m99a02vndscb5d";
> +    };
> +
> +    propagatedBuildInputs = with python3.pkgs; [ numpy ];
> +    doCheck = false;

Done
