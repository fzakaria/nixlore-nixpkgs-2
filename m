From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Fri, 02 Dec 2022 23:39:57 +0000
Message-ID: <203938.c1335962161@nixpkgs.nixlore.dev>
In-Reply-To: <203938@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#issuecomment-1335962161
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kradalby 👋 just stumbled upon this via a rando convo with Juan (I should have searched before hand tbh) 

Over at https://github.com/NixOS/nixpkgs/pull/204191 is my bump which I'll close out but please steal from it.

From what I can see rn there's three things missing from this pull-request rn

~~- [x]  Implement breaking change `noise.private_key_path has been added and is required for the new noise protocol.`~~
- [ ]  Implement breaking change https://github.com/juanfont/headscale/pull/768
- [ ]  Implement https://github.com/juanfont/headscale/pull/905

Also consider applying backport label due to security fix https://github.com/juanfont/headscale/pull/823
