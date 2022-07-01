From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 22:06:01 +0000
Message-ID: <179808.c1172747303@nixpkgs.nixlore.dev>
In-Reply-To: <179808@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#issuecomment-1172747303
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleted my `~/.config/discord` directory, and run:

```
$ ./result/bin/Discord
[OpenAsar > Init] OpenAsar unstable-2022-06-27
[OpenAsar > Settings] /home/thiagoko/.config/discord/settings.json {}
[OpenAsar > BuildInfo] { releaseChannel: 'stable', version: '0.0.18' }
[OpenAsar > Modules] Checking
[OpenAsar > Modules] Update: discord_desktop_core 0 -> 1
[OpenAsar > Modules] Update: discord_utils 0 -> 1
[OpenAsar > Modules] Finished discord_desktop_core@1
[OpenAsar > Modules] Finished discord_utils@1
[OpenAsar > Modules] Checking
Module ./ElectronTestRpc was not included.
[OpenAsar > Modules] Finished discord_game_utils@1
[OpenAsar > Modules] Finished discord_rpc@1
[OpenAsar > Modules] Finished discord_voice@1
[OpenAsar > Settings] Saved
[OpenAsar > AsarUpdate] Removed
```

LGTM.
