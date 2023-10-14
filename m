From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Sat, 14 Oct 2023 19:10:21 +0000
Message-ID: <249670.c1763141132@nixpkgs.nixlore.dev>
In-Reply-To: <249670@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#issuecomment-1763141132
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[@fin444 ](https://github.com/fin444)
token and tokens appear in local storage after successful login but on relaunch of app they are just not there.
tried adding NoDevtoolsWarning plugin, still same issue.
Looks like those lines might be related to this issue.
[discord] [ProcessUtilsElectron] setMemoryInformation not available.
[discord] [DatabaseManager] active user changed (now: undefined, was: null, was: undefined)
