From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Thu, 20 Jan 2022 23:46:48 +0000
Message-ID: <153255.c1018026148@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#issuecomment-1018026148
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to build it with [`buildBazelPackage`](https://github.com/NixOS/nixpkgs/blob/3e5848ef15c4b370d946959919f9f9b3551e9fe6/pkgs/build-support/build-bazel-package/default.nix). I'm not really familiar with it, but I just noticed someone has packaged jaxlib in nixpkgs, which might be an inspiration: https://github.com/NixOS/nixpkgs/blob/be5272250926e352427b3c62c6066a95c6592375/pkgs/development/python-modules/jaxlib/default.nix#L82
https://github.com/NixOS/nixpkgs/blob/be5272250926e352427b3c62c6066a95c6592375/pkgs/development/python-modules/jaxlib/default.nix#L255
