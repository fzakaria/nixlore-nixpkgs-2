From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Wed, 04 Jan 2023 12:58:00 +0000
Message-ID: <201859.c1370899406@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1370899406
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest to merge this as is and leave all the remaining packages broken for now.
> 
> https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1027108
> 
> Anyone want to maintain the other ~10 to 100 packages? If not I consider them unmaintained and also unimportant.
> 
> I am planning to merge this until the weekend.

We are now using the ActiveState fork which includes fixes for issues. If there are known security vulnerabilities, we can add them here as usual. If there are indeed still *so many* issues even with that fork, then yes, we should go ahead with this.

@thiagokokada, what is your view on this regarding known issues. Are there still (many) known security issues with the Python 2 ActiveState expression?

Note I think I should be removed as maintainer since I don't maintain this expression and have no interest in it, but it seems to me @thiagokokada does.

I find there is too much feeling in this thread about security and not enough backing. Having software being unmaintained or abandoned does not immediately make it insecure.
