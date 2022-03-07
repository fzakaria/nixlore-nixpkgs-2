From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: init at 1.3.1
Date: Mon, 07 Mar 2022 12:24:42 +0000
Message-ID: <162633.rc820655086@nixpkgs.nixlore.dev>
In-Reply-To: <162633.rc820552213@nixpkgs.nixlore.dev>
References: <162633@nixpkgs.nixlore.dev> <162633.rc820552213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162633#discussion_r820655086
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

I can swap it to be the commit referenced `https://github.com/crowdsecurity/crowdsec/pull/1302/commits/07f2b64f63ed339bc7f7664192452060929ccd2b.patch`
