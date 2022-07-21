From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxx-rs: init at 1.0.72
Date: Thu, 21 Jul 2022 15:56:57 +0000
Message-ID: <181339.rc926855995@nixpkgs.nixlore.dev>
In-Reply-To: <181339.rc926854890@nixpkgs.nixlore.dev>
References: <181339@nixpkgs.nixlore.dev> <181339.rc926854890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181339#discussion_r926855995
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxx-rs/default.nix b/pkgs/development/libraries/cxx-rs/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Safe FFI between Rust and C++";
> +    homepage = "https://github.com/dtolnay/cxx";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ centromere ];
> +    platforms = platforms.linux ++ platforms.darwin;

Thank you.
