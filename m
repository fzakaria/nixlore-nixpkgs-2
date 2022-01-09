From: "Retrodynen" <Retrodynen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latte-dock crashes systematically on start
Date: Sun, 09 Jan 2022 17:57:25 +0000
Message-ID: <150524.c1008345392@nixpkgs.nixlore.dev>
In-Reply-To: <150524@nixpkgs.nixlore.dev>
References: <150524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150524#issuecomment-1008345392
X-GitHub-Login: Retrodynen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~ ❯❯❯ latte-dock 
KCrash: Attempting to start /nix/store/11p8la1n0b67vq7vsryc4xr6g6kgv6hg-latte-dock-0.10.4/bin/latte-dock 
KCrash: Application 'latte-dock' crashing... 
"An instance is already running!, use --replace to restart Latte" 
[1]    31978 segmentation fault (core dumped)  latte-dock 
~ ❯❯❯ latte-dock --replace                                                                                                                                                                                      ✘ 139  
KCrash: Attempting to start /nix/store/11p8la1n0b67vq7vsryc4xr6g6kgv6hg-latte-dock-0.10.4/bin/latte-dock 
KCrash: Application 'latte-dock' crashing... 
[1]    34083 segmentation fault (core dumped)  latte-dock --replace

```
