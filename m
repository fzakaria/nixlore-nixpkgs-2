From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.collections-extended: init at 2.0.0
Date: Thu, 30 Sep 2021 23:55:59 +0000
Message-ID: <140094.rc719849433@nixpkgs.nixlore.dev>
In-Reply-To: <140094.patch.a30041c1a4a6@nixpkgs.nixlore.dev>
References: <140094@nixpkgs.nixlore.dev> <140094.patch.a30041c1a4a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140094#discussion_r719849433
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/collections-extended/default.nix b/pkgs/development/python-modules/collections-extended/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "sha256:16vyx8c5glqdyzjjpfwqp1cx8jlcshh0pi85n9mg8475ah07h7b5";
> +  };
> +
> +  # As of 2.0.0 the tests aren't in the distribution archive.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/mlenzen/collections-extended;

The url needs to be a string (quoted).
