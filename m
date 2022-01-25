From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ripe-atlas-sagan: init at 1.3.1
Date: Tue, 25 Jan 2022 18:31:01 +0000
Message-ID: <155267.rc792008379@nixpkgs.nixlore.dev>
In-Reply-To: <155267.rc791998828@nixpkgs.nixlore.dev>
References: <155267@nixpkgs.nixlore.dev> <155267.rc791998828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155267#discussion_r792008379
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ripe-atlas-sagan/default.nix b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    python-dateutil
> +    pytz
> +    cryptography
> +  ];
> +
> +  checkInputs = [
> +    nose
> +  ];

Ha, what system? I just retried and it "works", I am on x86_64.
