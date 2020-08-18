From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] minecraft-server: add declarative setting for ops.json
Date: Tue, 18 Aug 2020 09:04:04 +0000
Message-ID: <92711.c675357348@nixpkgs.nixlore.dev>
In-Reply-To: <92711@nixpkgs.nixlore.dev>
References: <92711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92711#issuecomment-675357348
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah that would be nice. One thought I've had for a while is to be able to toggle options between being static and dynamic. The static implementation of it would be declarative using the NixOS config (which is declarative, but also slow to change), and the dynamic implementation would allow runtime configuration. Changing an option between static and dynamic is still a bit hard though.

Wouldn't that be the same as having a `declarative` option?
Painless converting seems to be hard, but I think user themselves should be responsible for their data.
