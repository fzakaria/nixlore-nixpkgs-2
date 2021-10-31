From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn2nix: no sha1 for github tarballs
Date: Sun, 31 Oct 2021 07:02:15 +0000
Message-ID: <143890.c955647942@nixpkgs.nixlore.dev>
In-Reply-To: <143890@nixpkgs.nixlore.dev>
References: <143890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143890#issuecomment-955647942
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[On your branch](https://i.ckie.dev/vdIIdDj.txt):
```console
ckie@cookiemonster /tmp -> ((z nixpkgs && git reflog | head) && NIX_PATH=nixpkgs=/home/ckie/git/nixpkgs nix-shell -p yarn2nix '(yarn.override { nodejs = nodejs_latest; })' --run 'yarn init -y && yarn add discordjs/discord.js#d0bc4d7ff037035d4f315a0286b06f0a1ade29c1 && yarn2nix' 2>&1) | bokpa
https://i.ckie.dev/vdIIdDj.txt
```
[Upstream, on the commit your branch is based on](https://i.ckie.dev/PeXd5SD.txt):
```console
ckie@cookiemonster /tmp -> ((z nixpkgs && git reflog | head) && NIX_PATH=nixpkgs=/home/ckie/git/nixpkgs nix-shell -p yarn2nix '(yarn.override { nodejs = nodejs_latest; })' --run 'yarn init -y && yarn add discordjs/discord.js#d0bc4d7ff037035d4f315a0286b06f0a1ade29c1 && yarn2nix' 2>&1) | bokpa
https://i.ckie.dev/PeXd5SD.txt
```
<hr>

(For anyone else reading, this PR does not yet resolve the issue it intends to)
