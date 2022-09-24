From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtdeclarative: reduce closure size by removing reference to qtbase.dev
Date: Sat, 24 Sep 2022 16:13:47 +0000
Message-ID: <192778.c1257003631@nixpkgs.nixlore.dev>
In-Reply-To: <192778@nixpkgs.nixlore.dev>
References: <192778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192778#issuecomment-1257003631
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For all the packages built in the nixpkgs-review session
```
mozillavpn
qt6.qtdoc
qt6.qtvirtualkeyboard
qt6Packages.quazip
```
Still have references to `qtbase.dev` from their `$out`
