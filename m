From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minecraft, minecraft-server, papermc: remote code execution exploit (CVE-2021-44228)
Date: Fri, 10 Dec 2021 04:18:10 +0000
Message-ID: <149982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149982
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new vulnerability was recently discovered that affects minecraft clients and servers, allowing remote code execution,
### Sources

#### CVE

CVE-2021-44228

#### Papermc discord

![2021-12-10-140818_781x253_scrot](https://user-images.githubusercontent.com/63786778/145515746-588841d9-8a77-4d5f-a5fb-662fa06b102d.png)

#### Twitter

<blockquote class="twitter-tweet">A critical security issue has been found that affects Minecraft. If you have the game running, please shut down all running instances of the game and Launcher and restart - your Launcher will automatically download the fix.&mdash; slicedlime (@slicedlime) December 10, 2021 <https://twitter.com/slicedlime/status/1469150993527017483?ref_src=twsrc%5Etfw></blockquote>

### Updates

- [x] ~~minecraft: 2.2.1441 -> ?~~, updated through minecraft launcher
- [x] minecraft-server: 1.18 -> 1.18.1 - #150210
- [x] papermc: 1.17.1r97 -> 1.17.1r398 - #149983

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149982
