From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add derivation for ocs-url
Date: Fri, 08 Jul 2022 18:27:35 +0000
Message-ID: <180348.c1179258371@nixpkgs.nixlore.dev>
In-Reply-To: <180348@nixpkgs.nixlore.dev>
References: <180348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180348#issuecomment-1179258371
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing which is possibly related to Qt wrapping. Does the app start for you as is? Does it need KDE or something similar? Here is my failed attempt:

```
$ nix-build -A ocs-url
/nix/store/2b41jn5ldbrp4ish3lgpp5x5f8chs3bv-ocs-url
$ LANG=C ./result/bin/ocs-url
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
