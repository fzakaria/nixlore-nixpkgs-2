From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 28 Sep 2023 13:26:12 +0000
Message-ID: <254813.c1739172125@nixpkgs.nixlore.dev>
In-Reply-To: <254813@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#issuecomment-1739172125
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a particular reason to restrict `meta.platforms` (e.g. upstream statements to that effect)? I think we should leave the platforms enabled unless we know that they don't work. I use `armv7l` and the expectation is that things may break, so `meta.platforms` doesn't have to be perfect.
