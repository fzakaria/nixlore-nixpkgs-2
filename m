From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Thu, 18 Feb 2021 04:02:32 +0000
Message-ID: <93401.rc578117739@nixpkgs.nixlore.dev>
In-Reply-To: <93401.rc578091196@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev> <93401.rc578091196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#discussion_r578117739
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config
> -, ronn
> +, ronn, substituteAll
> +, mbrolaSupport ? true, mbrola

@jtojnar yes, that would be perfect. then one can install just the language they need
