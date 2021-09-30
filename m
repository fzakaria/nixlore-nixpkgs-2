From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-java-format: fix for jdk 16
Date: Thu, 30 Sep 2021 05:48:07 +0000
Message-ID: <139997.rc719076697@nixpkgs.nixlore.dev>
In-Reply-To: <139997.rc719066144@nixpkgs.nixlore.dev>
References: <139997@nixpkgs.nixlore.dev> <139997.rc719066144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139997#discussion_r719076697
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/google-java-format/default.nix b/pkgs/development/tools/google-java-format/default.nix
> @@ -21,7 +21,12 @@ stdenv.mkDerivation rec {
>      install -D ${src} $out/share/google-java-format/google-java-format.jar

You're right, I thought it was expected to place it in some other directory, but it's simpler to just do `java -jar ${src}`
