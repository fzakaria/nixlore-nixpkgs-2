From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/security/pam: fix #95798 & #128116
Date: Sun, 21 Aug 2022 18:28:16 +0000
Message-ID: <173495.r1079704271@nixpkgs.nixlore.dev>
In-Reply-To: <173495@nixpkgs.nixlore.dev>
References: <173495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173495#pullrequestreview-1079704271
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

IMO this seems to be the correct solution to the problem. Unfortunately I don't have a local setup to test this, but careful reading of `man 5 pam.d` confirms that this shouldn't be an issue. @fpletz You recently merged a change for pam, can you take a look?

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
