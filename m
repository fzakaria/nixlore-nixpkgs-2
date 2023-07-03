From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lemmy: Support secret options"
Date: Mon, 03 Jul 2023 02:39:32 +0000
Message-ID: <241200.c1617134201@nixpkgs.nixlore.dev>
In-Reply-To: <241200@nixpkgs.nixlore.dev>
References: <241200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241200#issuecomment-1617134201
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we do this a whole lot, so much so that there's a `utils.genJqSecretsReplacementSnippet` helper for exactly this kind of thing. the alternative is to pretty much not have secrets support, which is *a lot* worse than even a one-off solution like this.

if you really want to this changed, please consider using the utility function.
