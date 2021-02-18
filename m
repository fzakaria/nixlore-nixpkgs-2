From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Thu, 18 Feb 2021 02:52:08 +0000
Message-ID: <93401.rc578091196@nixpkgs.nixlore.dev>
In-Reply-To: <93401.patch.bcfd64fc1a24@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev> <93401.patch.bcfd64fc1a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#discussion_r578091196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkg-config
> -, ronn
> +, ronn, substituteAll
> +, mbrolaSupport ? true, mbrola

The voices are pretty big. Maybe we should disable it by default.
