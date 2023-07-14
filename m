From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/display-managers: don't touch graphical-session.target in xsession-wrapper
Date: Fri, 14 Jul 2023 19:53:06 +0000
Message-ID: <233981.c1636345447@nixpkgs.nixlore.dev>
In-Reply-To: <233981@nixpkgs.nixlore.dev>
References: <233981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233981#issuecomment-1636345447
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if still needed, but I tested stumpwm like this:

In one terminal: 
```
Xephyr :3
```

In another terminal:
```
DISPLAY=:3 /nix/store/...-stumpwm-22.11/bin/stumpwm
```

And it started.
