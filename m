From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_6: 6.2.0 -> 6.3.2
Date: Thu, 17 Aug 2023 05:37:29 +0000
Message-ID: <249613.r1581813189@nixpkgs.nixlore.dev>
In-Reply-To: <249613@nixpkgs.nixlore.dev>
References: <249613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249613#pullrequestreview-1581813189
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Very nice! Thanks! But you need to update the `fetchAttrs.sha256` of the derivations that use `buildBazelPackage` with `bazel_6`. See the failures of the ofborg builds for example, and you can also find them by searching for `bazel_6` in the repo, or by running https://github.com/Mic92/nixpkgs-review.
