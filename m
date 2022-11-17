From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.tide: init at 5.5.1
Date: Thu, 17 Nov 2022 16:32:30 +0000
Message-ID: <201646.c1318897566@nixpkgs.nixlore.dev>
In-Reply-To: <201646@nixpkgs.nixlore.dev>
References: <201646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1318897566
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be working for me when trying as follows:

```
~/src/nixpkgs add-tide ≡
❯ nix build --impure --expr 'with import ./. {}; wrapFish {
    pluginPkgs = [ fishPlugins.tide ];
  }'
~/src/nixpkgs add-tide ≡
❯ ./result/bin/fish
fish: Unknown command: _tide_1_line_prompt
fish:
_tide_1_line_prompt
^
in command substitution
fish: Unknown command
PATH=/home/kea/bin:/run/wrappers/bin:/home/kea/.nix-profile/bin:/etc/profiles/per-user/kea/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin CMD_DURATION=0 fish_bind_mode=default set _tide_prompt_2586425 (_tide_1_line_prompt)
                                                                                                                                                                                                                           ^
```
