From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update rtl88x2bu driver repository
Date: Wed, 12 Jan 2022 15:36:17 +0000
Message-ID: <147053.c1011170142@nixpkgs.nixlore.dev>
In-Reply-To: <147053@nixpkgs.nixlore.dev>
References: <147053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147053#issuecomment-1011170142
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the "pleasure" of having to deal with an adapter that needs this driver (Edimax EW-7822UAD). It is supported by neither the original repo nor the updated repo (despite the fact that the README claims support). I guess it's just a matter of adding USB IDs, and I can open the issue on the updated repo.

But here's the thing. I see that there are a number of different repos with this driver in different states of maintenance. What made you pick morrownr's repo over others? I am currently using [RinCat's repo](https://github.com/RinCat/RTL88x2BU-Linux-Driver) which claims to support more hardware, and it seems to work well, though I have only tested AP mode and haven't run a benchmark for an extended period of time. Would it make sense to switch repos entirely, or would you prefer to stick to morrownr?
