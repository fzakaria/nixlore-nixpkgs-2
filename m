From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: enable multiple instances of redis-server
Date: Sat, 15 Jan 2022 16:28:24 +0000
Message-ID: <142635.c1013711611@nixpkgs.nixlore.dev>
In-Reply-To: <142635@nixpkgs.nixlore.dev>
References: <142635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142635#issuecomment-1013711611
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this patch changed the semantics of the bind option? The docs still describe `null` as binding to all interfaces, but now this will not bind a TCP socket at all?
