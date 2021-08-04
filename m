From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmce: 21.0.0 -> 21.2.0
Date: Wed, 04 Aug 2021 13:15:39 +0000
Message-ID: <120072.rc682604544@nixpkgs.nixlore.dev>
In-Reply-To: <120072.patch.a94c37cb33b7@nixpkgs.nixlore.dev>
References: <120072@nixpkgs.nixlore.dev> <120072.patch.a94c37cb33b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120072#discussion_r682604544
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
> @@ -52,6 +52,7 @@ stdenv.mkDerivation rec {
>            "--no-server"
>            "--report-unsupported-elements-at-runtime"
>            "--initialize-at-run-time=org.postgresql.sspi.SSPIClient"
> +          "--initialize-at-run-time=org.httpkit.client.ClientSslEngineFactory\$SSLHolder"

Maybe it would be better to separate this on another commit.
