From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [20.09] backport of graalvm{8,11}-ce, babashka clj kondo
Date: Fri, 13 Nov 2020 20:21:00 +0000
Message-ID: <103598.rc523202292@nixpkgs.nixlore.dev>
In-Reply-To: <103598.rc523159436@nixpkgs.nixlore.dev>
References: <103598@nixpkgs.nixlore.dev> <103598.rc523159436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103598#discussion_r523202292
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
> @@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
>      '';

yeah it was only on the stable channel and I didn't notice as I allowBroken on my config because I'm investigating a different broken package right now.

Thanks for the review! I've added two more commits to fix the wrong atrribute.
