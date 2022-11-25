From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Fri, 25 Nov 2022 22:57:44 +0000
Message-ID: <201859.c1327921884@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1327921884
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> > But Oil uses Python 3.
>> 
>> No, it doesn't. http://www.oilshell.org/blog/2018/03/04.html#faq
>
>Oh, I see.
>
>Anyway, this will break all packages that depend on resholve and here are their maintainers:

Hm, Oil FAQ seems to imply that PyPy has worse performance on that specific code but no other problems? Would at least resholve work with PyPy27 Oil?
