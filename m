From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencryptoki: 3.8.2 -> 3.19.0
Date: Sat, 11 Feb 2023 21:19:35 +0000
Message-ID: <215543.c1426878753@nixpkgs.nixlore.dev>
In-Reply-To: <215543@nixpkgs.nixlore.dev>
References: <215543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215543#issuecomment-1426878753
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think all it needs is

```
  installFlags = [ "DESTDIR=${placeholder "out"}" ];
```
