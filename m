From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xorg.config: Extend docs
Date: Tue, 22 Jun 2021 23:55:54 +0000
Message-ID: <127166.c866412795@nixpkgs.nixlore.dev>
In-Reply-To: <127166@nixpkgs.nixlore.dev>
References: <127166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127166#issuecomment-866412795
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I approve of the documentation improvement, can't we change NixOS definitions to come before user definitions?

@roberth I'm nott quite sure: Maybe there are some use scenario where the user defines something into the xorg conifg at the top, and then NixOS config is supposed to override it.

I'll merge this doc change, so that it's clear what's happening, and then make a separate PR that changes the default, so that if that breaks something, it can be reverted easily.
