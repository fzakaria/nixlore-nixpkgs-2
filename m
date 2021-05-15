From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zprint: init at 1.1.2
Date: Sat, 15 May 2021 18:58:19 +0000
Message-ID: <123150.c841708852@nixpkgs.nixlore.dev>
In-Reply-To: <123150@nixpkgs.nixlore.dev>
References: <123150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123150#issuecomment-841708852
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! This is my first attempt at not only NixOS packaging, but linux packaging in general. I based this derivation on the babashka derivation, since they are both built with graalvm-ce. One thing that was confusing was that babashka uses graalvm11-ce.meta.platforms which evaluates to [ "x86_64-linux" "x86_64-darwin" ] but on search.nixos.org babashka platforms appear as only "x86_64-linux". How does that work? Both packages can only build on x86_64-linux I believe because GraalVM requires a license to build a native-image on Darwin.
