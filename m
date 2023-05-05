From: "Wraul" <Wraul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gdk-ERROR when starting bottles
Date: Fri, 05 May 2023 11:09:33 +0000
Message-ID: <229535.c1536095086@nixpkgs.nixlore.dev>
In-Reply-To: <229535@nixpkgs.nixlore.dev>
References: <229535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229535#issuecomment-1536095086
X-GitHub-Login: Wraul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should probably have mentioned that I'm using flakes to manage the entire system and I have the following nixpkgs input

```
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };
```

Could this be the reason that the root channel looks outdated? That I'm not actively using channels, if I understand correct.

Sorry for leaving that out. I'm not that familiar with NixOS yet, so I don't instinctively recognize what is relevant when reporting problems.
