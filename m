From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: fix crash on postgresql database usage
Date: Thu, 10 Nov 2022 10:03:46 +0000
Message-ID: <199865.r1175418774@nixpkgs.nixlore.dev>
In-Reply-To: <199865@nixpkgs.nixlore.dev>
References: <199865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199865#pullrequestreview-1175418774
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It seems to be working without it on my setup with PostgreSQL, but it might be
because I'm using a UNIX socket to connect and this path seems to have to do
with certificate loading (from a brief look at asyncpg).

Nevertheless, diff looks good to me :+1:

Reviewed-by: pacien <pacien@users.noreply.github.com>
