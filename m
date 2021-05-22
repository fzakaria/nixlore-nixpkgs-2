From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Sat, 22 May 2021 18:28:10 +0000
Message-ID: <123720.c846446515@nixpkgs.nixlore.dev>
In-Reply-To: <123720@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#issuecomment-846446515
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, but you are right that the path is copied anyway, so what I said isn't true. I guess this could leave a broken symlink if the copying fails because the link is created before the path is copied, but that seems fine to me.
