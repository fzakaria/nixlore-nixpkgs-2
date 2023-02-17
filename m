From: "hw-lunemann" <hw-lunemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: mangohud stopped working with soldier runtime beta
Date: Fri, 17 Feb 2023 11:21:39 +0000
Message-ID: <213366.c1434501968@nixpkgs.nixlore.dev>
In-Reply-To: <213366@nixpkgs.nixlore.dev>
References: <213366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213366#issuecomment-1434501968
X-GitHub-Login: hw-lunemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened an issue about this in the steam-runtime repo: https://github.com/ValveSoftware/steam-runtime/issues/562

The offending error seems to be: `111:51:57.315493: pressure-vessel-wrap[57602]: I: Unable to load library /nix/store/dz2hdxs2h9vqn1lqc17vk6523yqssymj-mangohud-0.6.8/$LIB/mangohud/libMangoHud.so: /home/REDACTED/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/libexec/steam-runtime-tools-0/x86_64-linux-gnu-inspect-library: error while loading shared libraries: libelf.so.1: cannot open shared object file: No such file or directory`

Note that the beta release this issue first appeared in is now the current release.
