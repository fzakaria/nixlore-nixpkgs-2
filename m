From: "sucrecacao" <sucrecacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld doesn't find libevent
Date: Fri, 28 Aug 2020 21:56:25 +0000
Message-ID: <96356.c683163594@nixpkgs.nixlore.dev>
In-Reply-To: <96356@nixpkgs.nixlore.dev>
References: <96356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96356#issuecomment-683163594
X-GitHub-Login: sucrecacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks you both for your quick answer

> you are supposed to run the compiler inside nix-shell with appropriate dependencies available: https://nixos.wiki/wiki/FAQ/I_installed_a_library_but_my_compiler_is_not_finding_it._Why%3F

I think the link you send me is not so clear. I put it in the category of documentation that is only clear for people who don't need the documentation ;)
I'm not a compiler and c/c++ expert, I just want to  `sudo make install` to run smoothly. 
In ubuntu the workflow is usually:
```
sudo apt install dep1 dep2 ...
sudo make install
```
What is the equivalent with nix ?
