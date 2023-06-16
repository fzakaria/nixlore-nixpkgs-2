From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: add systemd configuration
Date: Fri, 16 Jun 2023 11:16:39 +0000
Message-ID: <231108.c1594517726@nixpkgs.nixlore.dev>
In-Reply-To: <231108@nixpkgs.nixlore.dev>
References: <231108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231108#issuecomment-1594517726
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. You can probably remove this line:
```
    systemd.packages = [ cfg.package ];
```
as we don't rely on (potential, at this point) upstream units anymore.
