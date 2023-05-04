From: "koenw" <koenw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: Refactor to allow version override
Date: Thu, 04 May 2023 14:39:16 +0000
Message-ID: <225894.rc1185117954@nixpkgs.nixlore.dev>
In-Reply-To: <225894.rc1165556574@nixpkgs.nixlore.dev>
References: <225894@nixpkgs.nixlore.dev> <225894.rc1165556574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225894#discussion_r1185117954
X-GitHub-Login: koenw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openrct2/default.nix b/pkgs/games/openrct2/default.nix
> @@ -25,51 +25,54 @@
> [...]
> +, objects-version ? "1.3.8"
> +, objects-sha256 ? "sha256-7fKv2dSsWJ/YIneyVeuPMjdNI/kgJ7zkMoAgV/s240w="
> +, openmsx-version ? "1.1.0"
> +, openmsx-sha256 ? "sha256-SqTYJSst1tgVot/c4seuPQVoxnqWiM2Jb/pP3mHtkKs="
> +, opensfx-version ? "1.0.2"
> +, opensfx-sha256 ? "sha256-AMuCpq1Hszi2Vikto/cX9g81LwBDskaRMTLxNzU0/Gk="
> +, title-sequences-version ? "0.4.0"
> +, title-sequences-sha256 ? "sha256-anqCZkhYoaxPu3MYCYSsFFngOmPp2wnx2MGb0hj6W5U="

hey both, sorry for the late reply, I was on holiday :)

I agree accepting the sources would be way better, I clearly really needed that holiday... Sorry for the waste of time, I'll get back to it :)
