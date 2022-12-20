From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Tue, 20 Dec 2022 23:29:58 +0000
Message-ID: <204125.c1360464659@nixpkgs.nixlore.dev>
In-Reply-To: <204125@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#issuecomment-1360464659
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're trying to override both versions then something like this also works.

```
mesaOverride = mesa: mesa.overrideAttrs ...;
mesa = mesaOverride pkgs.mesa;
mesai686 = mesaOverride pkgs.pkgsi686.mesa;
```
