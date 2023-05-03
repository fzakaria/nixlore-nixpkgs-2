From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicost: init at 1.1.15
Date: Wed, 03 May 2023 22:04:48 +0000
Message-ID: <165666.rc1184337650@nixpkgs.nixlore.dev>
In-Reply-To: <165666.patch.4fe96125c92f@nixpkgs.nixlore.dev>
References: <165666@nixpkgs.nixlore.dev> <165666.patch.4fe96125c92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165666#discussion_r1184337650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix b/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    certifi
> +    pyopenssl
> +    tldextract
> +    python-dateutil
> +  ];
> +
> +  # Tests missing in source distribution
> +  doCheck = false;

Did you try fetching from github instead?
