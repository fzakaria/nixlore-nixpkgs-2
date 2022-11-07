From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 25.1 -> 25.1.2
Date: Mon, 07 Nov 2022 15:54:24 +0000
Message-ID: <196785.c1305816968@nixpkgs.nixlore.dev>
In-Reply-To: <196785@nixpkgs.nixlore.dev>
References: <196785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196785#issuecomment-1305816968
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres It still failed for me as of 9014fb7 when running `nix -vL build .#beam.packages.erlangR25.erlang-ls`, in the project's test suite.

https://gist.github.com/f055f61334f15e7dbdc8aaaa841d9e24
