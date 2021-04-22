From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IntelliJ IDEA Ultimate 2021.1 crashes on startup
Date: Thu, 22 Apr 2021 15:26:16 +0000
Message-ID: <119618.c824941013@nixpkgs.nixlore.dev>
In-Reply-To: <119618@nixpkgs.nixlore.dev>
References: <119618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119618#issuecomment-824941013
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Tchekda
> 
> Try if it crashes in a pure environment:
> 
> ```
> $ nix-shell --pure -p jetbrains.rider
> ```
@Mic92 
Hi, thank you for your proposition but sadly it doesn't work.... Here are the rider logs [Pastebin](https://pastebin.com/0HSLwpe0)
And here is the command I used `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/9abe4174c776625539ffa4c21477e7cf090bb587.tar.gz --pure -p jetbrains.rider` (I just took the latest commit as this time, so this specific commit isn't related to Jetbrains at all)
