From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Fix broken error suppression in setup script
Date: Wed, 18 May 2022 09:12:35 +0000
Message-ID: <171227.c1129767256@nixpkgs.nixlore.dev>
In-Reply-To: <171227@nixpkgs.nixlore.dev>
References: <171227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171227#issuecomment-1129767256
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, actually, why not both? ;) 

Seriously, the comment is obviously obsolete and should be removed, but if `app:enable` fails for a single app and stops (not sure fi that's actually the case, so please check that first) we should run `app:enable` for each declared app, right?
