From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.messagelib: add patch for compatibility with cmake 3.24
Date: Tue, 16 Aug 2022 15:35:27 +0000
Message-ID: <186967.c1216805799@nixpkgs.nixlore.dev>
In-Reply-To: <186967@nixpkgs.nixlore.dev>
References: <186967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186967#issuecomment-1216805799
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
minQtVersion = "5.15";
broken = lib.versionOlder libsForQt5.qtbase.version minQtVersion;
```
Most of them should be correct, the first four evaluate correctly manually, maybe nixpkgs-review got it wrong.
