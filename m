From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matplotlib 3.7.0 fails to evaluate for python 38
Date: Mon, 22 May 2023 09:37:10 +0000
Message-ID: <233069.c1556887668@nixpkgs.nixlore.dev>
In-Reply-To: <233069@nixpkgs.nixlore.dev>
References: <233069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233069#issuecomment-1556887668
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt greetings !

https://matplotlib.org/stable/devel/dependencies.html lists python 3.8 as compatible ( sorry you need to look at html title tag to see that its for version 3.7.1

matplotlib builds with this change, tested at d2c9a3d7f48cb158f9b240dceab793170378ac74

```
  disabled = pythonOlder "3.8";
```

I appreciate how much work you put into this, so I am happy to create a PR for this


@WhiteBlackGoose 
you should be able to just override `disabled` attribute of derivation, you can refer to nixpkgs manual for that, or let us know if you need some assistance
