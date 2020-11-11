From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: 0.33.0 -> 0.34.0
Date: Wed, 11 Nov 2020 12:02:41 +0000
Message-ID: <103199.c725384843@nixpkgs.nixlore.dev>
In-Reply-To: <103199@nixpkgs.nixlore.dev>
References: <103199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103199#issuecomment-725384843
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 103199` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package marked as broken and skipped:
> 
>     * wtf

@SuperSandro2000 the package is marked broken currently on macos. Nobody understood really why that happened. If you want, you could remove the `broken = ` setting and retry building it...
