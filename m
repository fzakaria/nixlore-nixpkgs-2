From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Tue, 12 Jul 2022 16:58:29 +0000
Message-ID: <181145.c1182014771@nixpkgs.nixlore.dev>
In-Reply-To: <181145@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#issuecomment-1182014771
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@s1341 Yes, right now I just added the .service needed. I can use realm discover to discover a local domain I have. Next on the chopping block is the conf file you mention. I will also need to package `adcli` in a separate derivation to make it talk to AD domains. 

I ended up wasting a bunch of time trying to figure out a way to test this optimally (hence the git mess). I finally have something setup. 

Right now, you should be able to test whatever functionality the default config provides.
