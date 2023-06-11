From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.filedepot: init at 0.9.0
Date: Sun, 11 Jun 2023 20:09:16 +0000
Message-ID: <237204.rc1225916001@nixpkgs.nixlore.dev>
In-Reply-To: <237204.patch.e3be7e3b8aa2@nixpkgs.nixlore.dev>
References: <237204@nixpkgs.nixlore.dev> <237204.patch.e3be7e3b8aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237204#discussion_r1225916001
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filedepot/default.nix b/pkgs/development/python-modules/filedepot/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  propagatedBuildInputs = [
> +    anyascii
> +  ];
> +
> +  nativeCheckInputs = [
> +    flaky
> +    mock
> +    paste

I think `paste` is not needed if tests in `examples` are not disabled. (I don't think it's a big deal though if we keep it.)
