From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Fri, 15 Mar 2024 23:44:16 +0000
Message-ID: <232458.c2000669617@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-2000669617
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `sh: line 1: xmessage: command not found`

```
❯ nix-locate bin/xmessage
xorg.xmessage.out                                16,056 x /nix/store/j4cjh5zg8xn6xg60i5jp5kq4jadx49zv-xmessage-1.0.6/bin/xmessage
```

Has wrapQtAppsHook got anything to do with this?
