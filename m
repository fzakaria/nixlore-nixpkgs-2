From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Proton games don't start anymore
Date: Tue, 20 Jul 2021 22:36:04 +0000
Message-ID: <130699.c883750565@nixpkgs.nixlore.dev>
In-Reply-To: <130699@nixpkgs.nixlore.dev>
References: <130699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130699#issuecomment-883750565
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
bwrap: execvp /usr/lib/pressure-vessel/from-host/bin/pressure-vessel-adverb: No such file or directory
```
is the most suspicious. Is this a missing dependency in the steam-fhs?
With commands from https://github.com/NixOS/nixpkgs/issues/100655
I have tried to poke around a bit but didn't get it right yet:

1. run `steam-run bash`
2. run `G_MESSAGES_DEBUG=all ~/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/run-in-soldier -- xterm`

While the output is similar to lunching a game (without `G_MESSAGES_DEBUG=all`), I can't get anything to start with any version of the Steam Linux Runtime
