From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: 0.8.0 -> 0.8.1
Date: Wed, 01 Mar 2023 16:55:16 +0000
Message-ID: <218843.rc1122052416@nixpkgs.nixlore.dev>
In-Reply-To: <218843.patch.78286a06b0ce@nixpkgs.nixlore.dev>
References: <218843@nixpkgs.nixlore.dev> <218843.patch.78286a06b0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218843#discussion_r1122052416
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -36,20 +40,19 @@ let
> [...]
>      checkFeatures = [
>        "k2v"
>        "kubernetes-discovery"
>      ] ++
>      (lib.optional (lib.versionAtLeast version "0.8") [
>        "bundled-libs"
>        "sled"
> -      "metrics"

Hm, why the removal?
