From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radvd: Fix ar not found when cross-compiling
Date: Fri, 12 Mar 2021 06:04:42 +0000
Message-ID: <116023.c797258155@nixpkgs.nixlore.dev>
In-Reply-To: <116023@nixpkgs.nixlore.dev>
References: <116023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116023#issuecomment-797258155
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you instead set it using the Nix syntax? 

```
  makeFlags = [
    "AR=$AR"
  ];
```
