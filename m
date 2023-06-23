From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xdg-open does not work in steam-run
Date: Fri, 23 Jun 2023 05:21:01 +0000
Message-ID: <237581.c1603695421@nixpkgs.nixlore.dev>
In-Reply-To: <237581@nixpkgs.nixlore.dev>
References: <237581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237581#issuecomment-1603695421
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora does this help to fix the issue  ? https://github.com/NixOS/nixpkgs/issues/237581

it fixes the issue I've discovered

```
xdg-open https://test.com

[kirillvr@tsutenkaku:~/nixpkgs]$ XPCOMGlueLoad error for file /nix/store/vly249ilmirndhn2n69lixpl410b1d8b-firefox-114.0.2/lib/firefox/libxul.so:
/lib64/libssl3.so: version `NSS_3.80' not found (required by /nix/store/vly249ilmirndhn2n69lixpl410b1d8b-firefox-114.0.2/lib/firefox/libxul.so)
Couldn't load XPCOM.

```
