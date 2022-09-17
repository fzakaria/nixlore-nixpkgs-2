From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-watch, stdenv: resolve aarch64-darwin objc redefinition errors
Date: Sat, 17 Sep 2022 15:15:55 +0000
Message-ID: <191235.rc973596576@nixpkgs.nixlore.dev>
In-Reply-To: <191235.rc972943718@nixpkgs.nixlore.dev>
References: <191235@nixpkgs.nixlore.dev> <191235.rc972943718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191235#discussion_r973596576
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
> @@ -1,4 +1,4 @@
> -{ frameworks, libs, libobjc, Libsystem, libnetwork }: with frameworks; with libs;

I feel like this is valuable reverse engineering, even if it's in part speculative. Do you think adding this as a comment in an appropriate place would allow the next person looking into it to have an easier time or refute the reasoning and be motivated to provide a better explanation?
