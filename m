From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.allowAliases: add NIXPKGS_ALLOW_ALIASES to have an easy way to
Date: Thu, 17 Nov 2022 17:17:45 +0000
Message-ID: <201619.c1318957143@nixpkgs.nixlore.dev>
In-Reply-To: <201619@nixpkgs.nixlore.dev>
References: <201619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201619#issuecomment-1318957143
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed the existence of aliases is a good thing, and so is even the use of aliases by third party* code, because it improves the range of compatibility.

That said, new names exist for a reason, and Nixpkgs is not third party code.
Also, over time it's good to move people over to new names for consistency. We need more `sinceRelease`, which facilitates a deprecation cycle.

(I hope my lecture wasn't too off-topic :))

\* third party meaning: not Nixpkgs, not the configuration author, but another source such as home-manager, nixos-hardware, or nixos-mailserver.
