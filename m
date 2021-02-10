From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nebula: add basic module
Date: Wed, 10 Feb 2021 01:52:10 +0000
Message-ID: <111518.r587171036@nixpkgs.nixlore.dev>
In-Reply-To: <111518@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518#pullrequestreview-587171036
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left a few comments on your module. I'm not sure if you're familiar with our RFC process or not, but recently [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) was approved and provides guidance to module authors. I thought you might want to give it a quick look.

I went ahead and [implemented some basic ideas from this RFC into your code](https://github.com/NixOS/nixpkgs/compare/master...aanderse:nixos/nebula?expand=1) so you could see one possible way your module would look if you were to use some of the ideas from this RFC.

Let me know if you have any questions or need a hand.
