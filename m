From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clpm: 0.3.5 -> 0.3.6
Date: Mon, 15 Feb 2021 14:11:06 +0000
Message-ID: <112901.c779247788@nixpkgs.nixlore.dev>
In-Reply-To: <112901@nixpkgs.nixlore.dev>
References: <112901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112901#issuecomment-779247788
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've been looking into this without getting anywhere. Seems like there's something with the symbolic link to openssl that's failing. However I cannot reproduce on my computer running Ubuntu and Nix 2.3.7. Do you see any obvious errors in the derivation? I find it strange that is was working fine with version 0.3.5.
