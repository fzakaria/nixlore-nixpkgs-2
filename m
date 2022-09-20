From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: 6.18.9 -> 6.18.10
Date: Tue, 20 Sep 2022 10:03:53 +0000
Message-ID: <191881.c1252126601@nixpkgs.nixlore.dev>
In-Reply-To: <191881@nixpkgs.nixlore.dev>
References: <191881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191881#issuecomment-1252126601
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks good to me. A question though, why did you explicitly specify `refs/tags/v${version}` in line 13. I don't see anything in the upstream repository which would require this ?
> > Thanks!
> 
> I guess this is intended as the update bot seems to prefer this format.
> 
> One issue I found, this script seems to fail
> 
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-191881]$ ./results/getmail6/bin/getmails
> ./results/getmail6/bin/getmails: line 86: /usr/bin/getmail: No such file or directory
> ```

Thanks for pointing it out. I'm not using it these days. Though, it looks like it'll need some patching. I'll submit a patch in few.
