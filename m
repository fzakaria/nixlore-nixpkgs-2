From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add occ internal option
Date: Sat, 20 Jun 2020 16:35:11 +0000
Message-ID: <91149.c647017769@nixpkgs.nixlore.dev>
In-Reply-To: <91149@nixpkgs.nixlore.dev>
References: <91149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91149#issuecomment-647017769
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to backport it to 20.03 but I'm not sure our backporting policies would allow this... I'm however sure it would not break anything and wouldn't change derivation hashes since this is a "pending" option

Well, it's  fairly useful addition (and probably even a "bugfix" since it wasn't possible to simply use `nextcloud-occ` for administrative tasks before) and I don't see how this would break something, so I'm fine with this.
