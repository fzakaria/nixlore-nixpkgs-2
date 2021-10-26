From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: 4.4 -> 4.4.1
Date: Tue, 26 Oct 2021 09:39:48 +0000
Message-ID: <142929.rc736345334@nixpkgs.nixlore.dev>
In-Reply-To: <142929.patch.205b617053ad@nixpkgs.nixlore.dev>
References: <142929@nixpkgs.nixlore.dev> <142929.patch.205b617053ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142929#discussion_r736345334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/4.nix b/pkgs/development/libraries/ffmpeg/4.nix
> @@ -7,43 +7,8 @@
> [...]
> -      sha256 = "0l8dqga5845f7d3wdbvd05i23saldq4pm2cyfdgszbr0c18sxagf";
> -    })
> -    (fetchpatch {
> -      name = "CVE-2021-38114.patch";
> -      url = "https://github.com/FFmpeg/FFmpeg/commit/7150f9575671f898382c370acae35f9087a30ba1.patch";
> -      sha256 = "0gwkc7v1wsh4j0am2nnskhsca1b5aqzhcfd41sd9mh2swsdyf27i";
> -    })
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
