From: "hexop" <hexop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add gammastep service
Date: Tue, 03 May 2022 12:34:04 +0000
Message-ID: <100888.c1116047769@nixpkgs.nixlore.dev>
In-Reply-To: <100888@nixpkgs.nixlore.dev>
References: <100888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100888#issuecomment-1116047769
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone that's interested in currently running gammastep, it's possible to do it this way:

```nix
services.redshift = {
    enable = true;
    package = pkgs.gammastep;
    executable = "/bin/gammastep";
};
```
