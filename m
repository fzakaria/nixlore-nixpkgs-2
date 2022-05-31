From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: init at 1.1.0
Date: Tue, 31 May 2022 15:36:00 +0000
Message-ID: <171694.rc885795669@nixpkgs.nixlore.dev>
In-Reply-To: <171694.rc873077517@nixpkgs.nixlore.dev>
References: <171694@nixpkgs.nixlore.dev> <171694.rc873077517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171694#discussion_r885795669
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    pkg-config
> +    libsecret
> +    libgnome-keyring
> +    pcre
> +  ];
> +  nativeBuildInputs = [ wrapQtAppsHook ];
> +
> +  configurePhase = ''

Sounds good, I did not know that there was an option for cmakeFlags.
