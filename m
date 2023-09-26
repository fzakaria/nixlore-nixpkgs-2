From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord: Darwin updates
Date: Tue, 26 Sep 2023 20:20:57 +0000
Message-ID: <257496.c1736236287@nixpkgs.nixlore.dev>
In-Reply-To: <257496@nixpkgs.nixlore.dev>
References: <257496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257496#issuecomment-1736236287
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ wget https://dl.discordapp.net/apps/osx/0.0.278/Discord.dmg
$ 7z x Discord.img
$ strings Discord/Discord.app/Contents/Frameworks/Electron\ Framework.framework/Versions/A/Electron\ Framework | grep Electron/
Chrome/108.0.5359.215 Electron/22.3.24
```

So I think it indeed fixes CVE-2023-5129.
