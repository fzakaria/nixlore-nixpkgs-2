From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plantuml: init at 0.3.0
Date: Wed, 20 Jul 2022 19:32:14 +0000
Message-ID: <179334.c1190673125@nixpkgs.nixlore.dev>
In-Reply-To: <179334@nixpkgs.nixlore.dev>
References: <179334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179334#issuecomment-1190673125
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `twine` is not needed, since it is for publishing to PyPI. `wheel` is also not needed, it's not listed in `setup.py`.
> 
> And it doesn't look like you are building the docs, so neither is `sphinx` (and `sphinx` should go into `nativeBuildinputs` in that case).

You're right. I just blindly copied the contents of the requirements.txt without thinking about whether these are actually required. Thanks for your time in reviewing this. 

I hope force pushing the changes was alright. My understanding is that in the end the commit message should say directly what was achieved instead of  having multiple commits list me fixing my mistakes. :)
