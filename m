From: "J4NV5" <J4NV5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Fri, 26 Nov 2021 20:49:55 +0000
Message-ID: <133984.c980430642@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-980430642
X-GitHub-Login: J4NV5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, this error with buildsrht enabled:
```
Nov 26 21:34:39 services systemd[2627007]: nginx.service: Failed to set up mount namespacing: /run/systemd/unit-root/var/log/nginx/buildsrht/logs: No such file or directory
Nov 26 21:34:39 services systemd[2627007]: nginx.service: Failed at step NAMESPACE spawning /nix/store/4q7z1zr4y7880ab1hl5w3vhwijspcm70-unit-script-nginx-pre-start/bin/nginx-pre-start: No such file or directory
```
