From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 15:46:28 +0000
Message-ID: <201859.c1333969593@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1333969593
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All maintainers were pinged in #148779. If people still haven't fixed their packages about a year later there's no reason to wait even longer.

I am not seeing some of the packages that I maintain there, including the `libretro.mame*` cores that it was added way before the Python 2 EOL. I even commented about this exactly issue [here](https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-986306140) (just because I was pinged for another packaged that I maintain). I can only assume this list is flawed (probably greping nixpkgs instead of the eval changes that we are seeing in this thread), and there is the possibility that some people has packages that they care about and they're not pinged about the deprecation.

Someone also commented about OpenJDK 11 early in thread, and I find zero references about it in that list.

> The only people whining here are those who use resholve which, btw, was added to Nixpkgs a year after Python 2's EOL date.

I participated in most of the discussions about resholve and I don't remember anyone complaining about it. Resholve is actually a great thing to have in nixpkgs and the alternatives right now are not even close to its feature set. While it is unfortunate that it uses Python 2, forcing it to be deprecated without a proper solution is not the way.
