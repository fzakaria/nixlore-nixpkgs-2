From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Tue, 04 Jul 2023 12:27:05 +0000
Message-ID: <241458.c1620157885@nixpkgs.nixlore.dev>
In-Reply-To: <241458@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#issuecomment-1620157885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was avoiding this because that left multiple commits wherein each one was broken; if you'd prefer, I can indeed split them out.

We do one commit per package update even if between the commits something is broken. Please consult the contributing guide for more details.

> They barely have support for anything less. Note that 3 months ago it was at 1.6.0, as included in @dotlambda's [previous incarnation of this PR](https://github.com/NixOS/nixpkgs/pull/233393/files#diff-1e6bf80c8cd719f30a6f001e8aa296035de88b1cdb8840b953cd66b5f203a44eR35). Multiple breaking bugs and performance regressions were addressed since 1.5.1, making the version in-Nixpkgs currently dangerous to use.

What hexa means is that this PR should target staging. See my standard template on how to do that.

----

This PR rebuilds a lot of packages which means we must target staging. Please follow the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) to not potentially ping a lot of people.
