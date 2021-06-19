From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash-identifier: init at 1.2
Date: Sat, 19 Jun 2021 23:18:18 +0000
Message-ID: <127490.rc654851591@nixpkgs.nixlore.dev>
In-Reply-To: <127490.rc654851139@nixpkgs.nixlore.dev>
References: <127490@nixpkgs.nixlore.dev> <127490.rc654851139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127490#discussion_r654851591
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hash-identifier/default.nix b/pkgs/tools/security/hash-identifier/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, fetchFromGitLab, python3, python3Packages }:

Okay good to know. The creddump package has both, and I basically copied it. I'll send in a PR to fix it as well.
