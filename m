From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,git}: disable new runtimes in useLLVM build
Date: Wed, 05 Jan 2022 13:24:26 +0000
Message-ID: <153463.c1005682486@nixpkgs.nixlore.dev>
In-Reply-To: <153463@nixpkgs.nixlore.dev>
References: <153463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153463#issuecomment-1005682486
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use it, sure. I'm just a bit hesitant to backport stuff in some kind of conditional that the average nixpkgs user will never hit if there's no consumer in the stable channel.
