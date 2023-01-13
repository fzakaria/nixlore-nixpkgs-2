From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Fri, 13 Jan 2023 09:43:25 +0000
Message-ID: <170466.c1381549866@nixpkgs.nixlore.dev>
In-Reply-To: <170466@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#issuecomment-1381549866
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @samueldr for fixing this! When I try to run `tokodon` via `nixpkgs-review` it runs for a few seconds but then crashes.
```
[nix-shell:~/.cache/nixpkgs-review/pr-170466-2]$ ./results/libsForQt5.tokodon/bin/tokodon 
Loading any accounts from settings.
qrc:/content/ui/main.qml:74: TypeError: Cannot read property 'instanceName' of null
Segmentation fault (core dumped)
```
