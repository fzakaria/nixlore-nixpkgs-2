From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.urwid: disable tests for pythons < 3
Date: Mon, 24 Aug 2020 14:04:39 +0000
Message-ID: <95339.c679147568@nixpkgs.nixlore.dev>
In-Reply-To: <95339@nixpkgs.nixlore.dev>
References: <95339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95339#issuecomment-679147568
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 23/08/2020 20:22, Jon wrote:
> do you mind adding:
> ```
>   pythonImportsCheck = [ "urwid" ];
> ```
> and then I can close mine  #96104
> 

Actually, lets close this one and keep yours, I didn't even know about
`isPy3k`, and you seem to have a clearer idea about what was broken
around here. I saw a failure I didn't want to look up and disabled tests
as a last (and only) resort.

I did want to ask, what does pythonImportsCheck do? I _also_ didn't know
about it.
