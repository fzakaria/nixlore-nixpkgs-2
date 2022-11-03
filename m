From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Thu, 03 Nov 2022 18:27:49 +0000
Message-ID: <199379.c1302511472@nixpkgs.nixlore.dev>
In-Reply-To: <199379@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#issuecomment-1302511472
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails build with:
```
/build/discord-screenaudio-9faabe1/submodules/rohrkabel/src/metadata.cpp:7:10: fatal error: pipewire/extensions/metadata.h: No such file or directory
    7 | #include <pipewire/extensions/metadata.h>
```
As far as I can tell this file should be present with the Pipewire package, not sure what I'm missing.
