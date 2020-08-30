From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 11:37:10 +0000
Message-ID: <95854.c683409822@nixpkgs.nixlore.dev>
In-Reply-To: <95854@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#issuecomment-683409822
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The editorconfig test stage is unhappy. 

```
pkgs/servers/matrix-synapse/matrix-appservice-irc/node-composition.nix:
	Wrong line endings or new final newline
```

I guess we need an exception like https://github.com/NixOS/nixpkgs/blob/5d8dd5c2598a74761411bc9bef7c9111d43d2429/.editorconfig#L98-L99

Maybe @zowoq has some input.
