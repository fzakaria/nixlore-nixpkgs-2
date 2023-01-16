From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami-*: 20221031.1308.130cc26 -> 20221220.0956.79e1207
Date: Mon, 16 Jan 2023 07:55:35 +0000
Message-ID: <207806.c1383619732@nixpkgs.nixlore.dev>
In-Reply-To: <207806@nixpkgs.nixlore.dev>
References: <207806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207806#issuecomment-1383619732
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why but #204198 will fix it anyway.

Thanks for pointing it out. It works because ffmpeg_5 is version 5.1.2 > 5.0.1 and already includes the fix for the SDL2 range check.
