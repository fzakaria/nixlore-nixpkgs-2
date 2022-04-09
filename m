From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imlib2: 1.7.5 -> 1.8.1
Date: Sat, 09 Apr 2022 15:14:48 +0000
Message-ID: <166452.c1094064856@nixpkgs.nixlore.dev>
In-Reply-To: <166452@nixpkgs.nixlore.dev>
References: <166452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1094064856
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#167079 Yes there are :grin: 

It's evaluating the result merged with staging.

Honestly I don't usually expect staging PRs to pass ofborg completely because of the huge volume of rebuilds that can be involved. Though it's usually worth taking a look at them for glaring errors anyway.

I do wonder if we should maybe be using `lib.availableOn` in some way for `passthru.tests`.
