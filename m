From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gusmobile: init at unstable-2020-03-17
Date: Sun, 07 Feb 2021 02:03:13 +0000
Message-ID: <112245.rc571516336@nixpkgs.nixlore.dev>
In-Reply-To: <112245.patch.28bf8d8acc81@nixpkgs.nixlore.dev>
References: <112245@nixpkgs.nixlore.dev> <112245.patch.28bf8d8acc81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112245#discussion_r571516336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gusmobile/default.nix b/pkgs/development/python-modules/gusmobile/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +      sha256 = "0wpvfk5kj23r83xfha6kidsh5c7y143y9ximlx3h92hih7rpskmn";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://git.carcosa.net/jmcbray/gusmobile";
> +    description = "A simple library for making Gemini protocol requests";
> +    license = licenses.agpl3;
> +    maintainers = [ jb55 ];

Please add yourself as a maintainer in a separate commit with the message ``maintainers: add jb55``.
