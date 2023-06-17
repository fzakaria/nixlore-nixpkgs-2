From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: requires database"
Date: Sat, 17 Jun 2023 17:40:53 +0000
Message-ID: <237544.c1595814948@nixpkgs.nixlore.dev>
In-Reply-To: <237544@nixpkgs.nixlore.dev>
References: <237544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237544#issuecomment-1595814948
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interesting fact about the starting of services in a transaction!

I think the case that is unexpected is `systemctl stop postgres` (gitea becomes inactive), then `systemctl start postgres` (gitea is still inactive).
This needs to be kept in mind when doing maintenance work.
