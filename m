From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-tools: adb: failed to check server version: protocol fault
Date: Sun, 03 Sep 2023 11:48:14 +0000
Message-ID: <253093.c1704261441@nixpkgs.nixlore.dev>
In-Reply-To: <253093@nixpkgs.nixlore.dev>
References: <253093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253093#issuecomment-1704261441
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`adb` build from latest master fails with the same error.

```
nix-build -A android-tools

./result/bin/adb devices
adb: failed to check server version: protocol fault (status 53 53 48 2d?!)
```
