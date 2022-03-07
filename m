From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: init at 1.3.1
Date: Mon, 07 Mar 2022 12:14:49 +0000
Message-ID: <162633.rc820648216@nixpkgs.nixlore.dev>
In-Reply-To: <162633.rc820552213@nixpkgs.nixlore.dev>
References: <162633@nixpkgs.nixlore.dev> <162633.rc820552213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162633#discussion_r820648216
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

It's part of this PR:

https://github.com/crowdsecurity/crowdsec/pull/1302

previously I've pulled a patch using https://github.com/crowdsecurity/crowdsec/pull/1302.patch but I was asked to replace it with the commit. I should have put a comment pointing to the PR

I only commit patches locally if they're not going to make it upstream and are nixpkgs specific
