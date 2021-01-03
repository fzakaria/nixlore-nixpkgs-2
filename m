From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 09:46:28 +0000
Message-ID: <108275.rc550982363@nixpkgs.nixlore.dev>
In-Reply-To: <108275.rc550980974@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev> <108275.rc550980974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#discussion_r550982363
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -6,51 +6,57 @@
> [...]
> -, enableWeb            ? true
> +, enableAbsubmit         ? stdenv.lib.elem stdenv.hostPlatform.system essentia-extractor.meta.platforms, essentia-extractor ? null
> +, enableAcousticbrainz   ? true
> +, enableAcoustid         ? true
> +, enableBadfiles         ? true, flac ? null, mp3val ? null
> +, enableBeatport         ? true
> +, enableBpsync           ? true
> +, enableConvert          ? true, ffmpeg_3 ? null

Done
