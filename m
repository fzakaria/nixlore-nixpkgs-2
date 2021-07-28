From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: 5.15.3 -> 5.15.5
Date: Wed, 28 Jul 2021 12:34:39 +0000
Message-ID: <131123.c888272271@nixpkgs.nixlore.dev>
In-Reply-To: <131123@nixpkgs.nixlore.dev>
References: <131123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131123#issuecomment-888272271
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed again with the latest commit:
```
[yuka@pi:~]$ nix-build "<nixpkgs>" -I nixpkgs=https://github.com/yu-re-ka/nixpkgs/archive/feature/qtwebengine-5-15-5.tar.gz -A qt5.qtwebengine
[...]
/nix/store/6mkrlj25q6g1b8f4bp8pxdmy5dk5294d-qtwebengine-5.15.5-v5.15.5-bin

[yuka@pi:~]$
```
I have been using this on my machines since a few days now (with qutebrowser) and didn't notice any issues.
