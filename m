From: "felipelalli" <felipelalli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Thu, 03 Aug 2023 12:46:27 +0000
Message-ID: <244159.c1663921397@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1663921397
X-GitHub-Login: felipelalli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That is working for me (not using flake) nixos-version: 23.05.2274.6dc93f0daec
> 
> My version is still 23.05.2162.6da4bc6cb07 - how can I upgrade? (I'm newbie on NixOS)

It worked for me:

```
sudo nix-channel --update
sudo nixos-rebuild switch
```
