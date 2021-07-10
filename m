From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell fails to start "no such file"
Date: Sat, 10 Jul 2021 00:12:23 +0000
Message-ID: <114183.c877518413@nixpkgs.nixlore.dev>
In-Reply-To: <114183@nixpkgs.nixlore.dev>
References: <114183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114183#issuecomment-877518413
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work here @mausch! I'm a big fan of micromamba for many of the reasons you listed in that PR. I'll also add that is uses much less memory for solves and seems to be more of a community effort. 

> Does not require any special FHS to operate (though environments created by conda/mamba still require FHS to be consumed)

Could you explain how you would then use the environments created from this? Do we have to do similar tricks to `chrootenv`?
