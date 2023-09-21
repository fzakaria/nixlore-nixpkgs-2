From: "nieomylnieja" <nieomylnieja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-3.10-qtile-0.22.1
Date: Thu, 21 Sep 2023 20:23:13 +0000
Message-ID: <252769.c1730246876@nixpkgs.nixlore.dev>
In-Reply-To: <252769@nixpkgs.nixlore.dev>
References: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1730246876
X-GitHub-Login: nieomylnieja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Zemrod which display manager are you using? I tried that with Lightdm, but I get a black screen when I try to login, and then get dropped back to Lightdm after some seconds. I didn't find anything in the qtile logs, or in journalctl. Very strange. I did something similar to what you did, but with flakes

Not sure If it's the same issue or If you haven't missed it, but I had the same problem and journalctl did catch the issue:

```
...xsession: line 8: /nix/store/h7xp423qy2s05glh2gw5a8gjprf5xfnv-python3-3.10.12-env/bin/qtile: No such file or directory
```
