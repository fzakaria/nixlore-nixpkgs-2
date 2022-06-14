From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asleap: init at 06-20-2021
Date: Tue, 14 Jun 2022 11:52:23 +0000
Message-ID: <175969.rc896720400@nixpkgs.nixlore.dev>
In-Reply-To: <175969.rc892875680@nixpkgs.nixlore.dev>
References: <175969@nixpkgs.nixlore.dev> <175969.rc892875680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175969#discussion_r896720400
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/asleap/default.nix b/pkgs/tools/networking/asleap/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "sha256-S6jS0cg9tHSfmP6VHyISkXJxczhPx3HDdxT46c+YmE8=";
> +  };
> +
> +  buildInputs = [ openssl libpcap libxcrypt ];
> +
> +  installPhase = ''
> +    install -Dm644 asleap $out/bin/asleap
> +    install -Dm644 genkeys $out/bin/genkeys

Should be fixed. Thought I had already pushed my changes. Whoops!
