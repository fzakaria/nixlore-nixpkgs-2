From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 19 Feb 2022 17:30:34 +0000
Message-ID: <160923.c1046067348@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1046067348
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issues:
* #78961, #124901 - Firefox failing to open when Discord/signal-desktop launches it with xdg-open due to wrapper adding incompatible libraries, definitely this issue
* #73077 - Related for sublime3
* #137871 #120228 - various issues where xdg-open silently fails, likely this issue but not confirmed
* #152059 - I thought this was due to missing +x originally, closed in favor of this issue.
* #60260 - General issue for wrapper env vars interfering
