From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: refactor
Date: Thu, 03 Feb 2022 20:05:37 +0000
Message-ID: <151542.c1029355028@nixpkgs.nixlore.dev>
In-Reply-To: <151542@nixpkgs.nixlore.dev>
References: <151542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151542#issuecomment-1029355028
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR should have seen an approval from the maintainer, @7c6f434c, before merging, since it quite obviously removed a workflow to automatically update ECL used by them.

I want to urge everyone doing “cleanups” in nixpkgs to ask themselves if the given change is *really* necessary and if it improves things. The `ecl` derivation could've made to conform with the `pname`/`version` scheme without regressing this workflow at all.
