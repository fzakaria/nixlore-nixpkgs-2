From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaac: init at 1.0-beta182
Date: Wed, 26 Jul 2023 15:46:25 +0000
Message-ID: <242764.rc1275170652@nixpkgs.nixlore.dev>
In-Reply-To: <242764.rc1271562753@nixpkgs.nixlore.dev>
References: <242764@nixpkgs.nixlore.dev> <242764.rc1271562753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242764#discussion_r1275170652
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/yaac/default.nix b/pkgs/applications/radio/yaac/default.nix
> @@ -0,0 +1,48 @@
> +{ ant, fetchsvn, jdk, jre8, lib, makeWrapper, stdenv, unzip }:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "yaac";
> +  version = "1.0-beta182";

I don't believe so, the versioning of the application is different from the sourceforge revision.

![image](https://github.com/NixOS/nixpkgs/assets/11077277/33b0678c-4dfa-4108-b594-8bafbb29502d)
