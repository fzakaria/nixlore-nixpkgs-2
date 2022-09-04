From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: 3.22 -> 3.24
Date: Sun, 04 Sep 2022 14:42:47 +0000
Message-ID: <189522.rc962325705@nixpkgs.nixlore.dev>
In-Reply-To: <189522.patch.cbf720c53c16@nixpkgs.nixlore.dev>
References: <189522@nixpkgs.nixlore.dev> <189522.patch.cbf720c53c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189522#discussion_r962325705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/procmail/default.nix b/pkgs/applications/misc/procmail/default.nix
> @@ -1,22 +1,22 @@
> [...]
> -      url = "https://sources.debian.org/data/main/p/procmail/3.22-26/debian/patches/30";
> -      sha256 = "11zmz1bj0v9pay3ldmyyg7473b80h89gycrhndsgg9q50yhcqaaq";
> -      name = "CVE-2017-16844";
> -    })
> -  ];
> +  buildInputs = [ sendmail ];
> +
> +  patches = [ ./autoconf.patch ];

Please move patches back to where it was. Also the name could be more descriptive.
