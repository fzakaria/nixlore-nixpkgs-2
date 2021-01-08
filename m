From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Fri, 08 Jan 2021 01:38:00 +0000
Message-ID: <108739.c756492268@nixpkgs.nixlore.dev>
In-Reply-To: <108739@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#issuecomment-756492268
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, using the first `/etc/nixos/configuration.nix` from here https://github.com/NixOS/nixpkgs/pull/108739#issuecomment-756484898:

```
[general]
fade=1
gamma=0.800000
location-provider=geoclue2
temp-day=5500
temp-night=3700
```
