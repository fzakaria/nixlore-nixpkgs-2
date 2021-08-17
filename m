From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.2.2 -> 6.0.0
Date: Tue, 17 Aug 2021 12:09:54 +0000
Message-ID: <128939.c900241755@nixpkgs.nixlore.dev>
In-Reply-To: <128939@nixpkgs.nixlore.dev>
References: <128939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128939#issuecomment-900241755
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried it out, doesn't work:

```
error: failed to initialize alpm library:
(root: /, dbpath: /nix/store/8klyg28y8hss4cknb0wdpyhy523hsz3k-pacman-6.0.0/var/lib/pacman/)
could not create database
```

seems like it wants to write something into the Nix store because some path is broken.
