From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginxMainline: enable ktls support
Date: Wed, 24 Nov 2021 17:56:16 +0000
Message-ID: <147027.c978103554@nixpkgs.nixlore.dev>
In-Reply-To: <147027@nixpkgs.nixlore.dev>
References: <147027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147027#issuecomment-978103554
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not find a method to check the `vhost.kTLS` parameter.
Example error:
```
error: value is a string while a set was expected

       at /home/user/works/src/nixpkgs/nixos/modules/services/web-servers/nginx/default.nix:939:35:

          938|
          939|     boot.kernelModules = optional vhost.kTLS [ "tls" ];
             |                                   ^
          940|
(use '--show-trace' to show detailed location information)

```
