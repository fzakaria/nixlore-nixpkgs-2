From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfdyndns: add option to use CF token
Date: Sat, 09 Sep 2023 12:24:18 +0000
Message-ID: <253728.c1712499430@nixpkgs.nixlore.dev>
In-Reply-To: <253728@nixpkgs.nixlore.dev>
References: <253728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253728#issuecomment-1712499430
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also small thing I just noticed looking at this module. Perhaps we should run it as a DynamicUser ?
(I didn't see the explicit need to define a user and a group, maybe I missed something. Unless someone is against it, I'll make a PR at some point).
