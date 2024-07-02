From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Tue, 02 Jul 2024 13:59:08 +0000
Message-ID: <209941.c2203272244@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#issuecomment-2203272244
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really? You made sure to use the very latest version d27c900cb723f4c6f03941c7c0b33a92e6411032? (Qt6 used to have this bug on a previous commit because I was not compiling mlt for Qt6, but I just tested both Qt5 & 6 with this commit  and both work for me…). If yes, are both versions (Qt5 & 6) failing? If yes, you can maybe try to reset the configuration, maybe it saved some outdated configuration. For this, try to run:
```
rm .config/kdenlive*
```
(or maybe do a backup if you value this config)

**EDIT**

Also, what happens if you go to Settings > run configuration wizard? If you get a message "missing MLT module: glaxnimate", it might be a sign that you either used the wrong version or cleaning the configuration might help?
