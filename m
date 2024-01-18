From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Thu, 18 Jan 2024 19:59:18 +0000
Message-ID: <257733.c1899121145@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#issuecomment-1899121145
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello again. I've been working on some changes that I thought would be painful to do through the review system. I think Sandros earlier comment about freeform was meant to hint at making the module in accordance with [`RFC-42`](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). This means including all settings that go into the config file into a `settings` attribute, and making that one freeform so that any non-declared settings also can be used with the module.

I've also added another test, just to verify that the program even runs when we do all the `basicAuthPassword` stuff.

Here's the patchset, hope you could take a look at it and maybe merge it into the commits: https://gist.github.com/h7x4/94185296658e58d3e5b93117aa9bc9a0. Feel free to ask questions if anything is unclear :grin:
