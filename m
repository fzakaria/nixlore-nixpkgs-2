From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow: fix build on aarch64-darwin
Date: Mon, 28 Nov 2022 22:46:02 +0000
Message-ID: <203417.r1196648528@nixpkgs.nixlore.dev>
In-Reply-To: <203417@nixpkgs.nixlore.dev>
References: <203417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203417#pullrequestreview-1196648528
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you ran into abseil-cpp configuration issue yet? That's what I saw on darwin in #192123, but wasn't able to figure out how to correctly patch the vendored dep in bazel.
