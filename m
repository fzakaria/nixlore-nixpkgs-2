From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl is broken due to DMCA takedown
Date: Fri, 23 Oct 2020 21:39:38 +0000
Message-ID: <101496.c715602269@nixpkgs.nixlore.dev>
In-Reply-To: <101496@nixpkgs.nixlore.dev>
References: <101496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101496#issuecomment-715602269
X-GitHub-Login: worldofpeace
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

Generally, it's not a good idea to put an unofficial fork of something that, github has already taken down the official, and to use something unofficial in a package collection like nixpkgs. If GitHub has to comply to these hostilities every fork is going to get flagged as well
