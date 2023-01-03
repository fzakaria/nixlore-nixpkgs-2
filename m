From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami-*: 20221031.1308.130cc26 -> 20221220.0956.79e1207
Date: Tue, 03 Jan 2023 22:12:55 +0000
Message-ID: <207806.rc1060997112@nixpkgs.nixlore.dev>
In-Reply-To: <207806.patch.ec5432af8cf8@nixpkgs.nixlore.dev>
References: <207806@nixpkgs.nixlore.dev> <207806.patch.ec5432af8cf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207806#discussion_r1060997112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/client.nix b/pkgs/applications/networking/instant-messengers/jami/client.nix
> @@ -31,14 +31,6 @@ stdenv.mkDerivation {
>  
>    sourceRoot = "source/client-qt";
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
