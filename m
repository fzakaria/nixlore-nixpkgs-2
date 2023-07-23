From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: init at 3.0
Date: Sun, 23 Jul 2023 22:35:36 +0000
Message-ID: <237952.rc1271569911@nixpkgs.nixlore.dev>
In-Reply-To: <237952.rc1263001236@nixpkgs.nixlore.dev>
References: <237952@nixpkgs.nixlore.dev> <237952.rc1263001236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237952#discussion_r1271569911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/sv-lang/default.nix b/pkgs/applications/science/electronics/sv-lang/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    nativeBuildInputs = [
> +      cmake
> +    ];
> +  };
> +
> +in
> +stdenv.mkDerivation rec {
> +  # its another name `slang` coincides with https://www.jedsoft.org/slang/

The change is the removal of the comment. pname's can clash, that's not a problem
