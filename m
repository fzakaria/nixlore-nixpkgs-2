From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leanify: init at unstable-2022-12-04
Date: Mon, 27 Mar 2023 18:09:26 +0000
Message-ID: <223300.c1485614161@nixpkgs.nixlore.dev>
In-Reply-To: <223300@nixpkgs.nixlore.dev>
References: <223300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223300#issuecomment-1485614161
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Umm, I looked at darwin support today and added the needed `libiconv` dependency, but now there are _really strange_ build errors. According to my internet research that happens when mixing compiler toolchains...
Has someone an idea here??

```log
ld: warning: ignoring file main.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x9C 0xDC 0x03 0x00 )
[...]
```
