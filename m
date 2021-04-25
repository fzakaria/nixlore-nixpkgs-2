From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 16:08:06 +0000
Message-ID: <120571.c826348369@nixpkgs.nixlore.dev>
In-Reply-To: <120571@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#issuecomment-826348369
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question would be: DynamicUser or fixed user? You probably can't give a DynamicUser write permissions to just about anywhere on the local disk. Is this a usecase where someone should specify explicit user/group? Or should we just allocate the borgbackup user/group?
