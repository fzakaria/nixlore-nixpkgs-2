From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde/gear: 22.04.3 -> 22.08.0
Date: Fri, 19 Aug 2022 20:25:23 +0000
Message-ID: <187453.rc950536471@nixpkgs.nixlore.dev>
In-Reply-To: <187453.rc950511295@nixpkgs.nixlore.dev>
References: <187453@nixpkgs.nixlore.dev> <187453.rc950511295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187453#discussion_r950536471
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/ksanecore.nix b/pkgs/applications/kde/ksanecore.nix
> @@ -0,0 +1,15 @@
> [...]
> +  pname = "ksanecore";
> +  meta = with lib; {
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ andrevmatos ];
> +  };
> +  nativeBuildInputs = [ extra-cmake-modules ];
> +  buildInputs = [ qtbase ki18n sane-backends ];
> +}

That's what I win by copy-pasting other derivations 🤦
Sorry about it. Amending.
