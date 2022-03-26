From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.3.1093 -> 1.11.0.1097
Date: Sat, 26 Mar 2022 21:26:09 +0000
Message-ID: <165870.r922359949@nixpkgs.nixlore.dev>
In-Reply-To: <165870@nixpkgs.nixlore.dev>
References: <165870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165870#pullrequestreview-922359949
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 165870` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- lumo
- obb

  1 package built:

- clojure

Lumo is already broken in `master`. `obb` is probably broken because `babashka`, that is broken in macOS because of another issue: #165670.

So I am approving this.
