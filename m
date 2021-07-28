From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: force root fs type
Date: Wed, 28 Jul 2021 14:29:10 +0000
Message-ID: <131760.c888356178@nixpkgs.nixlore.dev>
In-Reply-To: <131760@nixpkgs.nixlore.dev>
References: <131760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131760#issuecomment-888356178
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But you can always mkOverride an mkForce with a value below 50, can't you?

Afaik, this is true. I interpreted the comment in the way that `mkForce` usually means "ultima ratio". So, as an internal value, we should not take that place, just short of being the "ultima ratio" here and leave that spot open for the end user.
