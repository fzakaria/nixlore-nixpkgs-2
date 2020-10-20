From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Tue, 20 Oct 2020 11:44:38 +0000
Message-ID: <100833.c712791573@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-712791573
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should only require `foo-unstable-YYYY-MM-DD` if both versions can be installed at the same time (i.e., do not have conflicting files). For example, `nixUnstable` and `nixStable` should both have `nix` as `pname`, because they both provide the `nix` executable.

We need to distinguish them because otherwise, `nix-env` might upgrade to the unstable package. At least that it what I've heard. But I see we do not distinguish them for `nixStable` and `nixUnstable` so :woman_shrugging:
