From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lispPackages: Just use CL_SOURCE_REGISTRY, not both CL_SOURCE_REGISTRY and asdf:initialize-source-registry
Date: Sun, 23 Jan 2022 09:29:08 +0000
Message-ID: <154939.c1019446129@nixpkgs.nixlore.dev>
In-Reply-To: <154939@nixpkgs.nixlore.dev>
References: <154939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154939#issuecomment-1019446129
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Threw together [a thing](https://git.sr.ht/~remexre/clnix) using `CL_SOURCE_REGISTRY` exclusively; it's currently experimental-grade, but it builds everything in quicklisp-to-nix-systems.txt except cl-async-base and its dependents (investigation still needed), and 72% of nixpkgs as a whole.

Unless the issue is cl-async-base, it looks like going `CL_SOURCE_REGISTRY`-only ought to be viable?
