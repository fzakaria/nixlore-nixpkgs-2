From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.21.1 -> 22.0
Date: Tue, 14 Sep 2021 12:23:29 +0000
Message-ID: <137689.rc708212682@nixpkgs.nixlore.dev>
In-Reply-To: <137689.rc708205525@nixpkgs.nixlore.dev>
References: <137689@nixpkgs.nixlore.dev> <137689.rc708205525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137689#discussion_r708212682
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -24,23 +24,21 @@
>  
>  with lib;
>  let
> -  version = "0.21.1";
> -  majorMinorVersion = versions.majorMinor version;
>    desktop = fetchurl {
> -    url = "https://raw.githubusercontent.com/bitcoin-core/packaging/${majorMinorVersion}/debian/bitcoin-qt.desktop";
> +    url = "https://raw.githubusercontent.com/bitcoin-core/packaging/aacdf188e340c8292c8eae3f634eec6aa0dc3244/debian/bitcoin-qt.desktop";

Well, the upstream has stopped versioning stuff, see https://github.com/bitcoin-core/packaging/issues/70
