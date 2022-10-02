From: "nullishamy" <nullishamy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owofetch: init at 0.3.1
Date: Sun, 02 Oct 2022 15:34:13 +0000
Message-ID: <194070.rc985256553@nixpkgs.nixlore.dev>
In-Reply-To: <194070.rc985255859@nixpkgs.nixlore.dev>
References: <194070@nixpkgs.nixlore.dev> <194070.rc985255859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194070#discussion_r985256553
X-GitHub-Login: nullishamy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/owofetch/default.nix b/pkgs/tools/misc/owofetch/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "netthier";
> +    repo = "owofetch-rs";
> +    rev = "v${version}";
> +    sha256 = "sha256-I8mzOUvm72KLLBumpgn9gNyx9FKvUrB4ze1iM1+OA18=";
> +  };
> +
> +  cargoSha256 = "sha256-Rd3pMWAnNdUalDc/f1019Tiyn73JukV3K7rrXOf/INk=";

It was building when I tested earlier, but I'm now getting the same mismatch.
