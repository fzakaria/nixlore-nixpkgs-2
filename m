From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networking.defaultGateway: add new option for preferred source address
Date: Thu, 22 Dec 2022 17:09:45 +0000
Message-ID: <168796.r1227982249@nixpkgs.nixlore.dev>
In-Reply-To: <168796@nixpkgs.nixlore.dev>
References: <168796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168796#pullrequestreview-1227982249
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think scripted networking should slowly become deprecated, especially, when this change introduces hazardous sleeps.
But if you get some people interested in this, I would not be shocked to merge it with a mention of this caveat.
