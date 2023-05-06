From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: build with QT 6
Date: Sat, 06 May 2023 17:04:14 +0000
Message-ID: <230307.c1537182716@nixpkgs.nixlore.dev>
In-Reply-To: <230307@nixpkgs.nixlore.dev>
References: <230307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230307#issuecomment-1537182716
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce the same failure on `x86_64-darwin`. Tried building wireshark from `nixos-unstable` on the same machine and it fails with a different error.

```
FAILED: capture/CMakeFiles/caputils.dir/capture-pcap-util.c.o
```

It looks like it did still build fine here https://github.com/NixOS/nixpkgs/pull/227852
