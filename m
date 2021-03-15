From: "Hvassaa" <Hvassaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] touchegg: 1.1.1 -> 2.0.8
Date: Mon, 15 Mar 2021 11:56:11 +0000
Message-ID: <116393.c799360566@nixpkgs.nixlore.dev>
In-Reply-To: <116393@nixpkgs.nixlore.dev>
References: <116393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393#issuecomment-799360566
X-GitHub-Login: Hvassaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check from ofborg-eval `This PR does not cleanly list package outputs after merging.` gives the warning:
```Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead.```
I am not quite sure what the problem is. I tried fixing it in https://github.com/NixOS/nixpkgs/pull/116393/commits/d54f18ec5e346245e322984e19c7828224b600fb
