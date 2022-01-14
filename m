From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtrx: 7.1 -> 8.2.1 (resurrected)
Date: Fri, 14 Jan 2022 03:23:14 +0000
Message-ID: <153781.rc784482884@nixpkgs.nixlore.dev>
In-Reply-To: <153781.patch.ab001e250a4a@nixpkgs.nixlore.dev>
References: <153781@nixpkgs.nixlore.dev> <153781.patch.ab001e250a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153781#discussion_r784482884
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/dtrx/default.nix b/pkgs/tools/compression/dtrx/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dtrx-py";
> +    repo = "dtrx";
> +    rev = version;
> +    sha256 = "sha256-ayQ52teXWpw3ZvPhfqxFHxMZatQK9NKv/97ovANFZcE=";
> +  };
> +
> +  postInstall = ''

Put the `let` expression here.
