From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # interpreter does not know about replaced/stripped pacakges of minimal python called pkgs.python38
Date: Tue, 12 Jan 2021 23:42:20 +0000
Message-ID: <108840.c759107333@nixpkgs.nixlore.dev>
In-Reply-To: <108840@nixpkgs.nixlore.dev>
References: <108840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108840#issuecomment-759107333
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IT is NOT about changing the world. It's about change the name of a slim version of Python according to the standard semantic which very developer would expect (e.g. see docker)
> 
> one of THE MAIN reasons why it is necessary, is that all pypi packages expect the original python interpreter to be installed with - NOT a slim version.
> -> only with the python interpreter that represents the original one technically, there will be a way to enable smoothly and with "ease" pypi package imports without running into unnecessary issues and errors
> 
> Sorry but
> 
> please see the topic on [discourse](https://discourse.nixos.org/t/understand-nixpkgs-structure-semantic/10813)

If you open an issue here too, please be prepared to have some discussion here too.

>     * it shows clearly that no one (not experts) could explain it (or know about the origin/reason)
> 
>     * there is [no other reason](https://discourse.nixos.org/t/python3x-vs-python3xfull-package-name-change-in-2016-vs-standardized-semantic-adopt-to-standard-python-semantic/10896/3) mentioned then the difference in size of python38 and python38Full
[…]

https://discourse.nixos.org/t/understand-nixpkgs-structure-semantic/10813/7 names the reason (closure size), especially the sudden increase if we'd add this now. This is documented in the nixpkgs manual. Pypi isn't really used to compose python environments, but the tools described there, too.

I trust @FRidh's experience with the nixpkgs tool set, and if he thinks it should stay that way, I don't see why a separate discussion here would change something. I propose moving the discussion over to discourse until some consensus has been reached.
