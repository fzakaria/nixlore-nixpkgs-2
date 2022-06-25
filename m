From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regpg: init at 1.11
Date: Sat, 25 Jun 2022 14:36:13 +0000
Message-ID: <178526.r1019322728@nixpkgs.nixlore.dev>
In-Reply-To: <178526@nixpkgs.nixlore.dev>
References: <178526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178526#pullrequestreview-1019322728
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the main script of this package probably needs a wrapper that inserts `gpg` into its path. without such a wrapper you'd need to have gpg in your system path for this to work (which is likely to be the case, but we shouldn't depend on it)
