From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk8: 8u261 -> 8u271
Date: Mon, 11 Jan 2021 23:01:42 +0000
Message-ID: <109055.c758278830@nixpkgs.nixlore.dev>
In-Reply-To: <109055@nixpkgs.nixlore.dev>
References: <109055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109055#issuecomment-758278830
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run nixos#nixpkgs-review pr 109055` on x86_64:
```
https://github.com/NixOS/nixpkgs/pull/109055
9 packages built:
docear ib-controller ib-tws javacard-devkit jre8Plugin oraclejdk oraclejre processing sqldeveloper
```

on aarch64 (in both cases I had to manually download 3 unfree packages btw)
```
https://github.com/NixOS/nixpkgs/pull/109055
6 packages built:
docear ib-controller ib-tws jre8Plugin oraclejdk oraclejre

```

Also on aarch64
```
$ result/bin/java -version
java version "1.8.0_271"
Java(TM) SE Runtime Environment (build 1.8.0_271-b09)
Java HotSpot(TM) 64-Bit Server VM (build 25.271-b09, mixed mode)
```
