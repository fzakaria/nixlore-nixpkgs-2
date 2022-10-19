From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.trytond: 6.6.1 -> 6.6.5
Date: Wed, 19 Oct 2022 08:47:42 +0000
Message-ID: <190101.c1283650847@nixpkgs.nixlore.dev>
In-Reply-To: <190101@nixpkgs.nixlore.dev>
References: <190101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190101#issuecomment-1283650847
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, this doesn't look good :(
>
> ```
> 
> [nix-shell:~/.cache/nixpkgs-review/pr-190101]$ ./results/trytond/bin/trytond
> Traceback (most recent call last):
>   File "/nix/store/ipyvlycmvmr1glnzh71waqqcgrcc12s5-python3.10-trytond-6.4.5/bin/.trytond-wrapped", line 16, in <module>
>     import trytond.commandline as commandline
>   File "/nix/store/w1mhj9qdvy1n5bys7nj8836bwz776qcf-python3.9-trytond-6.4.5/lib/python3.9/site-packages/trytond/__init__.py", line 8, in <module>
>     from lxml import etree, objectify
> ImportError: cannot import name 'etree' from 'lxml' (/nix/store/jwk0yk2v9qhw4bbm5qxjmgg5q1lfim9k-python3.9-lxml-4.9.1/lib/python3.9/site-packages/lxml/__init__.py)
> 
> [nix-shell:~/.cache/nixpkgs-review/pr-190101]$ ./results/trytond/bin/trytond-admin 
> Traceback (most recent call last):
>   File "/nix/store/ipyvlycmvmr1glnzh71waqqcgrcc12s5-python3.10-trytond-6.4.5/bin/.trytond-admin-wrapped", line 13, in <module>
>     import trytond.commandline as commandline
>   File "/nix/store/w1mhj9qdvy1n5bys7nj8836bwz776qcf-python3.9-trytond-6.4.5/lib/python3.9/site-packages/trytond/__init__.py", line 8, in <module>
>     from lxml import etree, objectify
> ImportError: cannot import name 'etree' from 'lxml' (/nix/store/jwk0yk2v9qhw4bbm5qxjmgg5q1lfim9k-python3.9-lxml-4.9.1/lib/python3.9/site-packages/lxml/__init__.py)
> ```
Still broken for me
