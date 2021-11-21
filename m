From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.226 -> 0.237
Date: Sun, 21 Nov 2021 02:43:27 +0000
Message-ID: <146831.c974745589@nixpkgs.nixlore.dev>
In-Reply-To: <146831@nixpkgs.nixlore.dev>
References: <146831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146831#issuecomment-974745589
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see:
>
> ```
> ../../../../../src/osd/modules/sound/pulse_sound.cpp:24:10: fatal error: pulse/pulseaudio.h: No such file or directory
>    24 | #include <pulse/pulseaudio.h>
>       |          ^~~~~~~~~~~~~~~~~~~~
> ```
>
> Did they add a new dependency on pulseaudio?

Good catch. Let me try to add it to Linux compilation.
