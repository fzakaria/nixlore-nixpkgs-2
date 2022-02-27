From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stunnel: Make free-form
Date: Sun, 27 Feb 2022 01:19:49 +0000
Message-ID: <152065.r894453812@nixpkgs.nixlore.dev>
In-Reply-To: <152065@nixpkgs.nixlore.dev>
References: <152065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152065#pullrequestreview-894453812
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi! I've just been looking at converting something else to freeform and was pointed out at this: https://github.com/NixOS/rfcs/pull/42

long story short, it looks like there's a generic way of creating freeform modules now instead of your generateConfig -- I'm not sure if that's important though as long as it works? *clueless*

that aside it looks good at first glance, I'd need to actually try a few old configs to convince myself it's mostly compatible but need to find some more time to do that..

EDIT: in particular for freeform things you could probably use pkgs.formats.ini or toml as is? it looks like a good match
