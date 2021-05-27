From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --use-remote-sudo fails with sudo error
Date: Thu, 27 May 2021 15:01:43 +0000
Message-ID: <118655.c849708635@nixpkgs.nixlore.dev>
In-Reply-To: <118655@nixpkgs.nixlore.dev>
References: <118655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118655#issuecomment-849708635
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also trying `--use-remote-sudo` but it fails with another; also cryptic error:

```
$ nixos-rebuild switch --flake .#ryzen --use-remote-sudo --target-host ryzen
sudo: a terminal is required to read the password; either use the -S option to read from standard input or configure an askpass helpe
```
