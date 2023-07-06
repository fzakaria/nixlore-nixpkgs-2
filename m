From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nftables: add redirect for /etc/hosts to checkRuleset
Date: Thu, 06 Jul 2023 14:44:26 +0000
Message-ID: <241680.c1623809563@nixpkgs.nixlore.dev>
In-Reply-To: <241680@nixpkgs.nixlore.dev>
References: <241680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241680#issuecomment-1623809563
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is nice, but I think another option just for it is a bit overkill: I can't think of more files one would possibly need to redirect.
In #238846 I'm proposing to make the declaration of NIX_REDIRECTS extensible, so if needed users can add more redirects using the existing option `networking.nftables.preCheckRuleset`.
What do you think?
