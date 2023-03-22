From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: Adjust Go tags to dynamically link against sqlite
Date: Wed, 22 Mar 2023 11:35:00 +0000
Message-ID: <222339.c1479398980@nixpkgs.nixlore.dev>
In-Reply-To: <222339@nixpkgs.nixlore.dev>
References: <222339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222339#issuecomment-1479398980
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you are wondering why the merge is delaying...
> 
> Can anyone else try `nixpkgs-review` in this PR?
> 
> I'm having issues like these: ![image](https://user-images.githubusercontent.com/5861043/226886941-07723894-f0b8-46e6-8386-5e0715e5966c.png)
> 
> /nix/store/ipdjv17xnqrq0bfik9aj7x08sb6w4zkr-k3s-server-1.25.3+k3s1.drv Logs: https://termbin.com/5c4n
> 
> I have used this:
> 
> > nix run github:mic92/nixpkgs-review pr 222339

Your partition is filled try to garbage collect some ressources. Maybe your /tmp partition isn't enough
