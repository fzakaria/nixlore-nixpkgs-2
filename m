From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: unstable-2018-09-07 -> 9.0.0
Date: Tue, 28 Jun 2022 14:51:59 +0000
Message-ID: <178749.rc908583502@nixpkgs.nixlore.dev>
In-Reply-To: <178749.patch.0bae8e87bbe6@nixpkgs.nixlore.dev>
References: <178749@nixpkgs.nixlore.dev> <178749.patch.0bae8e87bbe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178749#discussion_r908583502
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmscon/default.nix b/pkgs/os-specific/linux/kmscon/default.nix
> @@ -1,46 +1,67 @@
> [...]
>      libtsm
>      libxkbcommon
>      libxslt
>      pango
>      pixman
>      systemd
> +    mesa
> +    ninja

`ninja` belongs to `nativeBuildInputs`.
