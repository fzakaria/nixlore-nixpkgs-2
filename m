From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.empyrical: init at 0.5.5
Date: Tue, 24 Nov 2020 23:26:59 +0000
Message-ID: <102721.rc530001423@nixpkgs.nixlore.dev>
In-Reply-To: <102721.patch.b3576b20321c@nixpkgs.nixlore.dev>
References: <102721@nixpkgs.nixlore.dev> <102721.patch.b3576b20321c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102721#discussion_r530001423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/empyrical/default.nix b/pkgs/development/python-modules/empyrical/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Common financial risk metrics";
> +    homepage = "https://quantopian.github.io/empyrical/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ evax ];
> +    platforms = platforms.unix;

This is not required in ``buildPythonPackage``.
