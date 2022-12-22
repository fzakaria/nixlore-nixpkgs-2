From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: document what `scriptArgs` is for
Date: Thu, 22 Dec 2022 15:43:14 +0000
Message-ID: <207268.r1227869956@nixpkgs.nixlore.dev>
In-Reply-To: <207268@nixpkgs.nixlore.dev>
References: <207268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207268#pullrequestreview-1227869956
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good. as for linking in `options.html`, we could move the manpage reference table to a special doc attribute that generates an MD footer with link targets? that way the renderers could remain agnostic and html output can get automatic linking with no extra effort.
