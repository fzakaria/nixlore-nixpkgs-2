From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: init at 1.3.1
Date: Tue, 15 Mar 2022 08:46:55 +0000
Message-ID: <162633.rc826714503@nixpkgs.nixlore.dev>
In-Reply-To: <162633.rc820552213@nixpkgs.nixlore.dev>
References: <162633@nixpkgs.nixlore.dev> <162633.rc820552213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162633#discussion_r826714503
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/crowdsec/default.nix b/pkgs/tools/security/crowdsec/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/06kellyjac/crowdsec/commit/07f2b64f63ed339bc7f7664192452060929ccd2b.patch";
> +      sha256 = "sha256-bTfJt3ZfHUsLRPGF6mHnaEsGNoMCvWS0sA4Ylw/o5ao=";
> +    })
> +  ];

Will do. I at least need to add some bouncers and maybe add a nixos module for configuration
