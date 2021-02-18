From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Thu, 18 Feb 2021 03:42:56 +0000
Message-ID: <93401.rc578111844@nixpkgs.nixlore.dev>
In-Reply-To: <93401.rc578091196@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev> <93401.rc578091196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#discussion_r578111844
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config
> -, ronn
> +, ronn, substituteAll
> +, mbrolaSupport ? true, mbrola

The improvement is very noticeable and it’s not like TTS is enabled anywhere by default. I would just leave it in for now and focus on writing a patch for espeak for finding mbrola voices in `XDG_DATA_DIRS` when I have some time.
