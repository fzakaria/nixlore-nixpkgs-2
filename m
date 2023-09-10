From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Sun, 10 Sep 2023 22:02:14 +0000
Message-ID: <250633.r1618925261@nixpkgs.nixlore.dev>
In-Reply-To: <250633@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#pullrequestreview-1618925261
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Cool approach, but is it possible to lessen the build burden by reusing `horizon-eda` in `python3Packages.horizon-eda`?

---

Result of `nixpkgs-review pr 250633` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- horizon-eda
- python310Packages.horizon-eda
- python311Packages.horizon-eda
