From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click-shell: init at 2.1
Date: Sun, 23 Oct 2022 13:47:13 +0000
Message-ID: <197366.rc1002713325@nixpkgs.nixlore.dev>
In-Reply-To: <197366.patch.2c2776b1881c@nixpkgs.nixlore.dev>
References: <197366@nixpkgs.nixlore.dev> <197366.patch.2c2776b1881c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197366#discussion_r1002713325
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-shell/default.nix b/pkgs/development/python-modules/click-shell/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  format = "setuptools";
> +
> +  # PyPi release is missing tests
> +  src = fetchFromGitHub {
> +    owner = "clarkperkins";
> +    repo = pname;
> +    rev = "refs/tags/${version}";
> +    sha256 = "0lla3dvaw7mxm96352gwgv4qp3pjh27lr8k1ra2y65ij1p7502p1";

```suggestion
    hash = "";
```

Use hash and provide an SRI-Hash instead.
