From: "stevana" <stevana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Sun, 03 Jan 2021 10:05:11 +0000
Message-ID: <105815.rc550984402@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc550913490@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc550913490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r550984402
X-GitHub-Login: stevana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
> @@ -31,7 +31,6 @@ stdenv.mkDerivation rec {
>        "-H:IncludeResources=BABASHKA_VERSION" \
>        "-H:IncludeResources=SCI_VERSION" \
>        -H:ReflectionConfigurationFiles=${reflectionJson} \
> -      --initialize-at-run-time=java.lang.Math\$RandomNumberGeneratorHolder \

Honestly, I have no idea. GraalVM keeps changing and a program that used to compile with one version of GraalVM and one set of flags suddenly doesn't in the next version, it's a mess.
