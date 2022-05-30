From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio impure, causes glibc errors
Date: Mon, 30 May 2022 17:37:25 +0000
Message-ID: <175290.c1141373094@nixpkgs.nixlore.dev>
In-Reply-To: <175290@nixpkgs.nixlore.dev>
References: <175290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175290#issuecomment-1141373094
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I cannot reproduce the error based on the YAML from the posted URL.

```
$ git describe
22.05-pre-48384-g4a88391c998
$ nix-shell -I nixpkgs=$(pwd) -p esphome --pure --run "esphome compile foo.yml"
. . .
INFO Successfully compiled program.
```
