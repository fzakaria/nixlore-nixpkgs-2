From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: init at 3.0
Date: Fri, 14 Jul 2023 03:20:40 +0000
Message-ID: <237952.rc1263249924@nixpkgs.nixlore.dev>
In-Reply-To: <237952.rc1263001236@nixpkgs.nixlore.dev>
References: <237952@nixpkgs.nixlore.dev> <237952.rc1263001236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237952#discussion_r1263249924
X-GitHub-Login: SharzyL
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

May I ask where is the change? Two lines look identical.
