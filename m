From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnat64: init at 0.05
Date: Wed, 05 May 2021 18:53:54 +0000
Message-ID: <121714.c832929800@nixpkgs.nixlore.dev>
In-Reply-To: <121714@nixpkgs.nixlore.dev>
References: <121714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714#issuecomment-832929800
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I'm doing it correctly but I don't think it works. When I run it on my NixOS system with your example command to a remote machine's SSH port it prints

```
20:32:46 libtnat64(49329): Could not open NAT64 configuration file (/etc/tnat64.conf), assuming all networks local
```

and exits.

Doing the same on my macOS system just runs the netcat command like normal without any such message, checking `lsof -f` shows `nc` only having IPv4 connections.
