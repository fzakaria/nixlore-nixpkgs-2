From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: support multiple `cargo` invocations
Date: Tue, 23 Feb 2021 11:21:46 +0000
Message-ID: <105825.c784130406@nixpkgs.nixlore.dev>
In-Reply-To: <105825@nixpkgs.nixlore.dev>
References: <105825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105825#issuecomment-784130406
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mean I should target the `staging` branch rather than `master`?

Yes, but that also requires quite some rewriting of this PR. `buildRustPackage` was completely rewritten to be hook-based (in order to support use of Cargo in e.g. Python packages). These changes are now in `staging-next` (they were merged to `staging`, because they require mass rebuilds). But until `staging-next` is merged into master, we shouldn't make any `buildRustPackage` changes in `master` to avoid merge conflicts.
