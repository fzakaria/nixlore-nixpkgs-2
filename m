From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: duplicate entries in generated file addons.nix
Date: Tue, 18 Aug 2020 19:21:41 +0000
Message-ID: <95512.c675666655@nixpkgs.nixlore.dev>
In-Reply-To: <95512@nixpkgs.nixlore.dev>
References: <95512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95512#issuecomment-675666655
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the script to generate it is broken. I have a manual fix here:

https://github.com/NixOS/nixpkgs/pull/95309/commits/4cbca0893af3b4bdac508894fb6d9b10040a5179
