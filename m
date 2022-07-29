From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting locale to "eo" causes NixOS to fail to build, citing "unknown keysym 'left_double_quotation_mark'"
Date: Fri, 29 Jul 2022 16:32:06 +0000
Message-ID: <179607.c1199689716@nixpkgs.nixlore.dev>
In-Reply-To: <179607@nixpkgs.nixlore.dev>
References: <179607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179607#issuecomment-1199689716
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking `git blame` here to figure out whom to contact. @dasJ , @rnhmjoj , @ju1m : do you know what could be causing this? I suspect it's because "eo" is one of the only languages that doesn't have a region, so the Nixpkgs logic for handing it breaks. 

This is a rather serious error, because it means that no one can use NixOS in this language.
