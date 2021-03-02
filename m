From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 02 Mar 2021 04:16:27 +0000
Message-ID: <114024.c788567430@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-788567430
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LuigiPiucco I ran `rm -rf ~/.steam/root/steamapps/compatdata/*`

[Here](https://gist.github.com/starcraft66/2e291589a73ce830a94099ced22fc460)'s the output of the proper `steam-runtime-system-info` command you posted and the steam proton debug log with Modern Warfare 2's custom launch options set to `PROTON_LOG=1 WINEDEBUG=+loaddll %command%`.
