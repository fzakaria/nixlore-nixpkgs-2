From: "0xC45" <0xC45@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regpg: init at 1.11
Date: Sat, 25 Jun 2022 15:30:19 +0000
Message-ID: <178526.c1166310697@nixpkgs.nixlore.dev>
In-Reply-To: <178526@nixpkgs.nixlore.dev>
References: <178526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178526#issuecomment-1166310697
X-GitHub-Login: 0xC45
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the main script of this package probably needs a wrapper that inserts `gpg` into its path. without such a wrapper you'd need to have gpg in your system path for this to work (which is likely to be the case, but we shouldn't depend on it)

Ah, good point. Done.
