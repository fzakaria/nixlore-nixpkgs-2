From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: init at 1.3.1
Date: Mon, 07 Mar 2022 10:06:02 +0000
Message-ID: <162633.rc820552213@nixpkgs.nixlore.dev>
In-Reply-To: <162633.patch.e180b76299c0@nixpkgs.nixlore.dev>
References: <162633@nixpkgs.nixlore.dev> <162633.patch.e180b76299c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162633#discussion_r820552213
X-GitHub-Login: TheSirC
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

Thank you a lot for taking the time to package this!
Maybe we should not tie this patch to your Github account : having it in plain text in the folder would be a good alternative maybe ?
