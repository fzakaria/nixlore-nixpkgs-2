From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Thu, 07 Jan 2021 01:40:25 +0000
Message-ID: <105815.rc553061443@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc550913490@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc550913490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r553061443
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
> @@ -31,7 +31,6 @@ stdenv.mkDerivation rec {
>        "-H:IncludeResources=BABASHKA_VERSION" \
>        "-H:IncludeResources=SCI_VERSION" \
>        -H:ReflectionConfigurationFiles=${reflectionJson} \
> -      --initialize-at-run-time=java.lang.Math\$RandomNumberGeneratorHolder \

Thanks for the clarification @borkdude!
