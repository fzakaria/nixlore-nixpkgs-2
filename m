From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiln: init at 0.2.1
Date: Mon, 05 Jul 2021 18:48:37 +0000
Message-ID: <125268.rc664088854@nixpkgs.nixlore.dev>
In-Reply-To: <125268.rc646047508@nixpkgs.nixlore.dev>
References: <125268@nixpkgs.nixlore.dev> <125268.rc646047508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125268#discussion_r664088854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiln/default.nix b/pkgs/applications/misc/kiln/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-ERDStRh5M2X2Nnvut97IhN0PjZvS9ePMEscsLCiXWiI=";
> +  };
> +
> +  nativeBuildInputs = [ scdoc ];
> +
> +  vendorSha256 = "sha256-bMpzebwbVHAbBtw0uuGyWd4wnM9z6tlsEQN4S/iucgk=";
> +
> +  doBuild = false;

They usually assume things which do not work for NixOS.
