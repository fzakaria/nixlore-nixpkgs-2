From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-server 1.2021.12 -> 1.2022.2
Date: Wed, 09 Mar 2022 12:34:58 +0000
Message-ID: <163431.c1062877339@nixpkgs.nixlore.dev>
In-Reply-To: <163431@nixpkgs.nixlore.dev>
References: <163431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163431#issuecomment-1062877339
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nazarewk I encountered this problem as well when I tried to update this package. My workaround was to use a different jdk `jdk17_headless` https://github.com/NixOS/nixpkgs/pull/159063 based on https://stackoverflow.com/questions/63154787/maven-is-not-using-java-11-fatal-error-compiling-invalid-target-release-11. It's possible that such a change would require updating the jre used in the [plantuml-server module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/plantuml-server.nix) to a newer java version as well.

I didn't go through with it since the output hash of deps kept changing.
