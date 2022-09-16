From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-watch, stdenv: resolve aarch64-darwin objc redefinition errors
Date: Fri, 16 Sep 2022 14:02:35 +0000
Message-ID: <191235.rc973060398@nixpkgs.nixlore.dev>
In-Reply-To: <191235.rc972943718@nixpkgs.nixlore.dev>
References: <191235@nixpkgs.nixlore.dev> <191235.rc972943718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191235#discussion_r973060398
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
> @@ -1,4 +1,4 @@
> -{ frameworks, libs, libobjc, Libsystem, libnetwork }: with frameworks; with libs;

Ok, same question to @tjni then : )

Should we not be explicit in our Libsystem dependencies? I know stdenv brings it along implicitly but if being explicit doesn't hurt it makes things a lot easier to understand.

(Also, if you changed the commits, you as author seems appropriate, maybe add `Co-authored-by:` if they're still based on stephank's work though.)
