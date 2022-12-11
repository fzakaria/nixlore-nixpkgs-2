From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] russ: init at unstable-2022-11-19
Date: Sun, 11 Dec 2022 03:23:37 +0000
Message-ID: <205478.c1345445955@nixpkgs.nixlore.dev>
In-Reply-To: <205478@nixpkgs.nixlore.dev>
References: <205478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205478#issuecomment-1345445955
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg labels `10.rebuild-linux: 0` because `Function called without required argument "Security"`. You probably want `darwin.apple_sdk.frameworks.Security` :upside_down_face: 

Edit: Ah, Ofborg says you probably want `darwin.apple_sdk.frameworks.AppKit` as well...
