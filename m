From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libisl: Make derivations generic, add 0.24
Date: Sun, 21 Nov 2021 00:45:50 +0000
Message-ID: <146693.c974733554@nixpkgs.nixlore.dev>
In-Reply-To: <146693@nixpkgs.nixlore.dev>
References: <146693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146693#issuecomment-974733554
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The callPackage-inside-callPackage pattern here breaks overriding so stdenv won't build. Switching to `import ./generic.nix` fixes this. The changes are too big for an inline comment so I'll issue a PR against your fork to demonstrate.
