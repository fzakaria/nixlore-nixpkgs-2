From: "simonkampe" <simonkampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Wed, 18 Jan 2023 19:00:25 +0000
Message-ID: <196556.rc1073955735@nixpkgs.nixlore.dev>
In-Reply-To: <196556.rc1073544940@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.rc1073544940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r1073955735
X-GitHub-Login: simonkampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/igh-ethercat-master/default.nix b/pkgs/os-specific/linux/igh-ethercat-master/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    "--disable-e1000"
> +    "--disable-e1000e"
> +    "--disable-r8169"
> +    "--disable-igb"
> +    "--enable-ccat"
> +  ];
> +
> +  #configurePhase = ''

Removed
