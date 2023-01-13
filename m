From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation.man.mandb: Add skipPackages option, and include nixos-version
Date: Fri, 13 Jan 2023 13:36:56 +0000
Message-ID: <209939.c1381860014@nixpkgs.nixlore.dev>
In-Reply-To: <209939@nixpkgs.nixlore.dev>
References: <209939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209939#issuecomment-1381860014
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AIUI, so long as the `system-path` derivation is being rebuilt, the man caches will be rebuilt too, regardless of whether the changed packages even have man pages. So there's no way to avoid the rebuild without introducing a runtime indirection. If I'm wrong about that, feel free to correct me.
