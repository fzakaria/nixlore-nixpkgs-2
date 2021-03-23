From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-valgrind: upgrade to 2.0.0; shellhub-agent: upgrade to 0.6.0
Date: Tue, 23 Mar 2021 00:54:59 +0000
Message-ID: <117249.c804503470@nixpkgs.nixlore.dev>
In-Reply-To: <117249@nixpkgs.nixlore.dev>
References: <117249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117249#issuecomment-804503470
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zseri the tests are more complicated. It seems to call itself internally and it for any reason fails.

Inside `nix-shell` I succeed in running it by just adding `valgrind` but during the build, it fails. I couldn't figure why so I disabled it for now.
