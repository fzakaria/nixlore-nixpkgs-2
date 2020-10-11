From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: "Something has gone wrong." (cannot login)
Date: Sun, 11 Oct 2020 10:13:31 +0000
Message-ID: <100030.c706681557@nixpkgs.nixlore.dev>
In-Reply-To: <100030@nixpkgs.nixlore.dev>
References: <100030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100030#issuecomment-706681557
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Can you try applying 7c95602 and f6427b2 locally.
> 
> I have to see how to do that.

I can make a branch in my fork with those patches and you could

```
nixos-rebuild -I nixpkgs=https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz boot
```

or maybe you have a local nixpkgs checkout already.

Edit: I pushed the branch
Edit edit: there's a different version of sysprof so we'll have to wait for a version of that patch for 20.09
