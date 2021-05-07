From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: init at 0.1, add service module
Date: Fri, 07 May 2021 20:57:00 +0000
Message-ID: <97972.c834774554@nixpkgs.nixlore.dev>
In-Reply-To: <97972@nixpkgs.nixlore.dev>
References: <97972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97972#issuecomment-834774554
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this,

```
❯ sudo nixos-rebuild switch
warning: Git tree '/etc/nixos' is dirty
warning: updating lock file '/etc/nixos/flake.lock':
* Updated 'nixpkgs': 'github:nixos/nixpkgs/1c16013bd6e94da748b41cc123c6b509a23eb440' -> 'github:nixos/nixpkgs/9468b073267c9159d79b89686fabd09367f74ac3'
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error:
       Failed assertions:
       - You have set services.power-profiles-daemon.enable = true;
       which conflicts with services.tlp.enable = true;
```

The tlp setting seems to be coming from https://github.com/NixOS/nixos-hardware which I use.
