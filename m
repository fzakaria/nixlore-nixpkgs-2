From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabba: easy access to various JDK versions
Date: Sat, 05 Dec 2020 11:50:00 +0000
Message-ID: <105924.c739240940@nixpkgs.nixlore.dev>
In-Reply-To: <105924@nixpkgs.nixlore.dev>
References: <105924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105924#issuecomment-739240940
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that there are more libraries JDK depends on: `pkgs/development/compilers/zulu/default.nix`.  It also set `JAVA_HOME` and `CLASSPATH`.

`adoptopenjdk-bin` (`pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix`) also set `passthru.jre` and `passthru.home`.  Some packages depend on the variables. It also states a problem of `freetype` on Raspberry Pis (#57733).
