From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himitsu-keyring: init at 0.1.0
Date: Mon, 29 Aug 2022 10:58:20 +0000
Message-ID: <178747.rc957177961@nixpkgs.nixlore.dev>
In-Reply-To: <178747.patch.3897ef993c99@nixpkgs.nixlore.dev>
References: <178747@nixpkgs.nixlore.dev> <178747.patch.3897ef993c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178747#discussion_r957177961
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/himitsu-keyring/default.nix b/pkgs/tools/security/himitsu-keyring/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      pygobject3
> +    ]))
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://git.sr.ht/~martijnbraam/keyring/";
> +    description = "Himitsu keystore frontend";
> +    license = licenses.gpl3Only;

The license seems to be lgpl rather than gpl - https://git.sr.ht/~martijnbraam/keyring/tree/master/item/LICENSE#L1
