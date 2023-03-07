From: "prrlvr" <prrlvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] re-flex: init at 3.3.1
Date: Tue, 07 Mar 2023 22:27:15 +0000
Message-ID: <219895.rc1128673754@nixpkgs.nixlore.dev>
In-Reply-To: <219895.rc1127836049@nixpkgs.nixlore.dev>
References: <219895@nixpkgs.nixlore.dev> <219895.rc1127836049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219895#discussion_r1128673754
X-GitHub-Login: prrlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/re-flex/default.nix b/pkgs/development/tools/parsing/re-flex/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "L7p2u0tRfC80FDkf+5aNxcMVWlHgJoTirGMsSeGqv9A=";
> +  };
> +
> +  nativeBuildInputs = [ boost autoconf automake ];
> +
> +  doCheck = true;
> +  doInstallCheck = true;

Thank you, I have edited.
