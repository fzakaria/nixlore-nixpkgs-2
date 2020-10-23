From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl is broken due to DMCA takedown
Date: Fri, 23 Oct 2020 21:45:52 +0000
Message-ID: <101496.c715604388@nixpkgs.nixlore.dev>
In-Reply-To: <101496@nixpkgs.nixlore.dev>
References: <101496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101496#issuecomment-715604388
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be viable to use an unofficial fork?
> Otherwise, is it possible to instruct users to do a simple override?
> 
> ```
> youtube-dl.overrideAttrs (_: {
>   src = pkgs.fetchgit {
>     ...
>   };
> })
> ```

I think this could possibly lead to a takedown of nixpkgs? (I'm not a lawyer and didn't even read the DMCA laws, Germany doesn't have such a thing (yet))
