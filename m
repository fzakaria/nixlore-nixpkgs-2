From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protontricks: 1.4.2 -> 1.4.3
Date: Wed, 23 Dec 2020 01:08:36 +0000
Message-ID: <106800.c749861249@nixpkgs.nixlore.dev>
In-Reply-To: <106800@nixpkgs.nixlore.dev>
References: <106800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106800#issuecomment-749861249
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106800` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:
protontricks

Tested and worked. Only issue is Winetricks not being on a recent version (#107433 should solve it)
```bash
[nix-shell:~/.cache/nixpkgs-review/pr-106800-1]$ protontricks --gui
winetricks GUI enabled, using zenity 3.32.0
------------------------------------------------------
You are running winetricks-20200412, latest upstream is winetricks-20201206!
------------------------------------------------------
------------------------------------------------------
You should update using your distribution's package manager, --self-update, or manually.
------------------------------------------------------
```
