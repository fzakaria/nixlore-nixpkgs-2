From: "JonathanILevi" <JonathanILevi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GFIE (Greenfish Icon Editor Pro)
Date: Fri, 16 Oct 2020 01:41:49 +0000
Message-ID: <100666.c709678966@nixpkgs.nixlore.dev>
In-Reply-To: <100666@nixpkgs.nixlore.dev>
References: <100666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100666#issuecomment-709678966
X-GitHub-Login: JonathanILevi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been trying to build this myself.  I first tried just using the bin download, I was recommended to pursue building from source.

I am getting errors beyond my ability.

Here is what I have so far:
[https://gist.github.com/JonathanILevi/26eda224c611534286d7c5eda71b9fdf](https://gist.github.com/JonathanILevi/26eda224c611534286d7c5eda71b9fdf)

It is coded mostly in Pascal.

There is a before build shell script which just runs a python script (which is where I am getting my first crash):
[https://github.com/JonathanILevi/gfie-src/blob/main/linux_before_build.sh](https://github.com/JonathanILevi/gfie-src/blob/main/linux_before_build.sh)

There is then a build shell script:
[https://github.com/JonathanILevi/gfie-src/blob/main/linux_build.sh](https://github.com/JonathanILevi/gfie-src/blob/main/linux_build.sh)

There is also a how-to-compile.txt:
[https://github.com/JonathanILevi/gfie-src/blob/main/how-to-compile.txt](https://github.com/JonathanILevi/gfie-src/blob/main/how-to-compile.txt)
