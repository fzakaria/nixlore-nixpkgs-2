From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Sat, 14 Aug 2021 05:44:58 +0000
Message-ID: <130882.c898830481@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-898830481
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, neat! https://github.com/NixOS/nixos-hardware/pull/291 sounds great :+1: 

The problem still remains on the current LTS kernel though (`5.10.x`), which does require the module you linked to. I tried building it quickly but failed (probably just missing some dependencies).

Not sure if it's good practice to force XPS 9700 users off the LTS kernel by default. :thinking: 
@Mic92 We might need some guidance here.
