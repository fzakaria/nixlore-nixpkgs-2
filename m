From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam controller not recognized by steam after steam update
Date: Wed, 23 Dec 2020 16:21:52 +0000
Message-ID: <107446.c750371866@nixpkgs.nixlore.dev>
In-Reply-To: <107446@nixpkgs.nixlore.dev>
References: <107446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107446#issuecomment-750371866
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nevermind, looks like steam changed the directory structure:
```
$ find . -name '*.rules'
./subprojects/steam-devices/60-steam-vr.rules
./subprojects/steam-devices/60-steam-input.rules
```
