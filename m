From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: include meta.inputLicenses and meta.outputLicenses
Date: Wed, 05 Jun 2024 04:57:30 +0000
Message-ID: <216571.c2148855841@nixpkgs.nixlore.dev>
In-Reply-To: <216571@nixpkgs.nixlore.dev>
References: <216571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216571#issuecomment-2148855841
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this already possible under the current system with e.g.
```nix
mkDerivation {
	src = fetchzip {
		meta.license = lib.licenses.bsd2;
	};
	meta.license = lib.licenses.gpl3Plus;
}
```
