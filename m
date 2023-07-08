From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add commonServerConfig option
Date: Sat, 08 Jul 2023 12:54:23 +0000
Message-ID: <240429.r1520703242@nixpkgs.nixlore.dev>
In-Reply-To: <240429@nixpkgs.nixlore.dev>
References: <240429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240429#pullrequestreview-1520703242
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The NGINX module is too complicated to provide simple ad-hoc options IMHO, I'd accept an approach where you would have the capability to attach "common server config" to a group of servers rather than all servers.

`commonServerConfig."*" = {...};`
and for example, `virtualHosts.partOfGroup = "*"` or something.
