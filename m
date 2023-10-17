From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thermald: allow ignoring cpuid check
Date: Tue, 17 Oct 2023 17:16:20 +0000
Message-ID: <251782.r1682947576@nixpkgs.nixlore.dev>
In-Reply-To: <251782@nixpkgs.nixlore.dev>
References: <251782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251782#pullrequestreview-1682947576
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Checked the docs, the option exists and does as adverticed here. I'm new to testing nixos services so i may not know how to run the proper tests, but i could not locate a thermald specific one.

- [x] changes are backward compatible
- [x] removed options are declared with `mkRemovedOptionModule`
- [x] changes that are not backward compatible are documented in release notes
- [x] module tests succeed on x86_64-linux
    - ther are none, but `tests.nixos-functions.nixos-test` builds
- [x] options types are appropriate
- [x] options description is set
- [ ] options example is provided
  - its a bool
- [x] documentation affected by the changes is updated

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
