From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Wed, 23 Feb 2022 11:05:51 +0000
Message-ID: <161221.rc812780114@nixpkgs.nixlore.dev>
In-Reply-To: <161221@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r812780114
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    libX11
> +    stdenv.cc.cc

Is `stdenv.cc.cc` really needed here? The compiler and its related tools should be available by default since `stdenv.mkDerivation` is used.
