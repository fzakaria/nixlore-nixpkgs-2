From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: build with meson
Date: Wed, 16 Nov 2022 09:11:18 +0000
Message-ID: <201379.c1316648661@nixpkgs.nixlore.dev>
In-Reply-To: <201379@nixpkgs.nixlore.dev>
References: <201379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201379#issuecomment-1316648661
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be unable to find our SDK. If you enable `macos-10-14-features` (which our SDK certainly supports) you get:

```
meson.build:1470:0: ERROR: Feature macos-10-14-features cannot be enabled: a suitable macos sdk version could not be found!
```
