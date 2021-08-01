From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: fix build on aarch64-darwin
Date: Sun, 01 Aug 2021 09:16:26 +0000
Message-ID: <132271.rc680480216@nixpkgs.nixlore.dev>
In-Reply-To: <132271.rc680462354@nixpkgs.nixlore.dev>
References: <132271@nixpkgs.nixlore.dev> <132271.rc680462354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132271#discussion_r680480216
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -85,6 +85,7 @@ stdenv.mkDerivation rec {
>      [ "--disable-solaris"
>        "--disable-jack"
>        "--disable-oss-output"
> +      "--disable-neon-opt"

Done
