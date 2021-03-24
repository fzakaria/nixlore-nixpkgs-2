From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepspeech: init at 0.9.3
Date: Wed, 24 Mar 2021 17:48:24 +0000
Message-ID: <117416.rc600721432@nixpkgs.nixlore.dev>
In-Reply-To: <117416.rc600685883@nixpkgs.nixlore.dev>
References: <117416@nixpkgs.nixlore.dev> <117416.rc600685883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117416#discussion_r600721432
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/deepspeech/default.nix b/pkgs/misc/deepspeech/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchurl, autoPatchelfHook }:
> +
> +stdenv.mkDerivation rec {
> +  name = "deepspeech-${version}";
> +  version = "0.9.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mozilla/DeepSpeech/releases/download/v${version}/native_client.amd64.cpu.linux.tar.xz";

Ideally yes, but it would be complex and I have no time to implement it at this point.
