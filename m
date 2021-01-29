From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] darwin: check apple headers
Date: Fri, 29 Jan 2021 18:37:21 +0000
Message-ID: <109368.rc567017489@nixpkgs.nixlore.dev>
In-Reply-To: <109368.patch.79c264411e3c@nixpkgs.nixlore.dev>
References: <109368@nixpkgs.nixlore.dev> <109368.patch.79c264411e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109368#discussion_r567017489
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/removefile/default.nix b/pkgs/os-specific/darwin/apple-source-releases/removefile/default.nix
> @@ -1,4 +1,4 @@
> -{ appleDerivation }:
> +{ appleDerivation, headersOnly ? true }:

Why do you add an unused parameter? This will be removed.
