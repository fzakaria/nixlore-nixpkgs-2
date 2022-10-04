From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] lua: test the interpreter
Date: Tue, 04 Oct 2022 23:26:12 +0000
Message-ID: <177556.rc987408474@nixpkgs.nixlore.dev>
In-Reply-To: <177556.r1130714040@nixpkgs.nixlore.dev>
References: <177556@nixpkgs.nixlore.dev> <177556.r1130714040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177556#discussion_r987408474
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/tests.nix b/pkgs/development/interpreters/lua-5/tests.nix
> @@ -0,0 +1,69 @@
> [...]
> +  wrapLib = import ../../../test/make-wrapper/lib.nix;
> +
> +  nmt = fetchFromGitLab {
> +    owner = "rycee";
> +    repo = "nmt";
> +    rev = "d2cc8c1042b1c2511f68f40e2790a8c0e29eeb42";
> +    sha256 = "1ykcvyx82nhdq167kbnpgwkgjib8ii7c92y3427v986n2s5lsskc";
> +  };

`nmt` here is unused code.
