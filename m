From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.19.3 -> 1.20.1
Date: Tue, 22 Sep 2020 21:16:13 +0000
Message-ID: <98476.r493852974@nixpkgs.nixlore.dev>
In-Reply-To: <98476@nixpkgs.nixlore.dev>
References: <98476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98476#pullrequestreview-493852974
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reading the changelog, I can't find mention of security fixes, and there's this backwards-compatibility warning.

So… as I guess synapse' retro-compat story in the federation is still as bad as before, I'd say maybe let's backport to 20.09 but not 20.03, thus keeping 20.03 stable?

Reviewed-by: Ekleog <Ekleog@users.noreply.github.com>
