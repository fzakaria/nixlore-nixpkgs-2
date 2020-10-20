From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Tue, 20 Oct 2020 10:48:54 +0000
Message-ID: <100833.c712764458@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-712764458
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we also mention that “If there are multiple version branches of a project installed, their `pname`s need to be distinct. For example `fooUnstable` should have `"foo-unstable"` as `pname` and `fooDev` should have `"foo-dev"` as `pname`. This can lead to having `-unstable` suffix both in `pname` and `version` but it should not matter.”

I think we should only require `foo-unstable-YYYY-MM-DD` if both versions can be installed at the same time (i.e., do not have conflicting files).  For example, `nixUnstable` and `nixStable` should both have `nix` as `pname`, because they both provide the `nix` executable.
