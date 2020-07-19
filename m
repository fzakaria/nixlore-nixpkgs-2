From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exim: add DMARC support
Date: Sun, 19 Jul 2020 15:41:53 +0000
Message-ID: <93357.rc456923434@nixpkgs.nixlore.dev>
In-Reply-To: <93357.rc456879287@nixpkgs.nixlore.dev>
References: <93357@nixpkgs.nixlore.dev> <93357.rc456879287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93357#discussion_r456923434
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopendmarc/default.nix b/pkgs/development/libraries/libopendmarc/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "trusteddomainproject";
> +    repo = "opendmarc";
> +    rev = "rel-opendmarc-${builtins.replaceStrings [ "." ] [ "-" ] version}";
> +    sha256 = "sha256-SQH85FLfVEEtYhR1+A1XxCDMiTjDgLQX6zifbLxCa5c=";
> +  };

I don't think I understand what you're asking. `version` is in line 5 and `src` in line 17?
