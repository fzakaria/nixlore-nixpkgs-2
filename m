From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 22 Dec 2023 12:32:47 +0000
Message-ID: <251687.c1867634717@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1867634717
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I want to look into why a Cryptpad release is 800+ MB in size (compressed!). That's kind of silly for a JavaScript based web app.
> 
> Apparently it bundles [ONLYOFFICE](https://www.onlyoffice.com/)?
> 
> ```shell
> arrakis:~/src/cryptpad-5.6.0$ du -sh www/common/onlyoffice
> 1.8G	www/common/onlyoffice
> ```
> 
> sheesh...

Yes... this is one of the reasons that I prefer and use every day [hedgedoc](https://hedgedoc.org/) (available in Nix!).
