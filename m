From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: Upgrade ocamlformat and ppxlib
Date: Fri, 22 Jan 2021 08:15:30 +0000
Message-ID: <109288.c765224681@nixpkgs.nixlore.dev>
In-Reply-To: <109288@nixpkgs.nixlore.dev>
References: <109288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109288#issuecomment-765224681
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged into master as bf010dac668c26989a6ffef967730076eb46ed12.

I’ve made two changes to the first commit. I’ve first increased the `min_version` bound that was too optimistic. Then I’ve ensured that the versions of `ppxlib` that were already there were not modified by this commit (in particular, the order of the `buildInputs` is preserved): this trivially ensures that the thousands of packages that use `ppxlib` are not affected by this unrelated addition.
