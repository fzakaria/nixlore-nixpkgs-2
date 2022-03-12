From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/earlyoom: bring the module up to date
Date: Sat, 12 Mar 2022 10:46:54 +0000
Message-ID: <163663.r907986437@nixpkgs.nixlore.dev>
In-Reply-To: <163663@nixpkgs.nixlore.dev>
References: <163663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163663#pullrequestreview-907986437
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tried on my very simple configuration
```
    services.earlyoom = {
      enable = true;
      freeMemThreshold = 5; # <5% free
    };
```
and it still seems to work.

Reviewed-by: Profpatsch <Profpatsch@users.noreply.github.com>
