From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: init
Date: Sat, 11 Sep 2021 21:39:47 +0000
Message-ID: <137325.r751998703@nixpkgs.nixlore.dev>
In-Reply-To: <137325@nixpkgs.nixlore.dev>
References: <137325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137325#pullrequestreview-751998703
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Actually, from my perspective, it's actually better to use the INI generator since it allows specifying any valid Git config values directly in Nix without having to tediously define each one by hand. I guess the only downside is that invalid values would be allowed, but this seems like an acceptable trade-off since `git` will just silently ignore these. 

Good work, I've been wanting this for a while now :+1:

Reviewed-by: nrdxp <nrdxp@users.noreply.github.com>
