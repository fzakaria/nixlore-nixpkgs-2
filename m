From: "colino17" <colino17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gasket: moved to linux-kernels.nix
Date: Tue, 13 Jun 2023 18:17:27 +0000
Message-ID: <232136.c1589809804@nixpkgs.nixlore.dev>
In-Reply-To: <232136@nixpkgs.nixlore.dev>
References: <232136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232136#issuecomment-1589809804
X-GitHub-Login: colino17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would this being unmerged be the reason that the gasket/apex modules aren't loading? I'm using the default kernel and have this in my config:

```nix
  environment.systemPackages = with pkgs; [
    gasket
  ];
```

Is there a workaround that I can add to my config to load the modules until this is merged? Thanks!
