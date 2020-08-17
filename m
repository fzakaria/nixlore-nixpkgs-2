From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doh-proxy-rust: init at 0.3.8
Date: Mon, 17 Aug 2020 21:32:04 +0000
Message-ID: <91318.r468845151@nixpkgs.nixlore.dev>
In-Reply-To: <91318@nixpkgs.nixlore.dev>
References: <91318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91318#pullrequestreview-468845151
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the derivation looks good to me; but i don't have familiarity enough on NixOS to comment on the module.
I would rebase your commit though so it's:
1. add maintainer
2. init doh-proxy

Looks like nixpkgs is already getting into namespace issues :(
