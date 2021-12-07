From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: move to nodejs-14_x, regenerate
Date: Tue, 07 Dec 2021 11:06:18 +0000
Message-ID: <149120.c987820101@nixpkgs.nixlore.dev>
In-Reply-To: <149120@nixpkgs.nixlore.dev>
References: <149120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149120#issuecomment-987820101
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #142915 (currently in staging) moved `nodejs` to Node 16, but had to [override `nodePackages` to use 14](https://github.com/NixOS/nixpkgs/pull/142915/commits/471e8174d81f10b7be4132db2769b03252b2eea1), since node2nix output is broken with 16 right now. Setting the default to Node 16 might be less useful than 14, at least while #132456 is unresolved.

Hmm, `nodePackages.svgo` doesn't build when I regenerate nodePackages with nodejs-14 either. What's the relationship here?
