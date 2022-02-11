From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: add libpulseaudio as optional dependency
Date: Fri, 11 Feb 2022 14:33:32 +0000
Message-ID: <157940.c1036272557@nixpkgs.nixlore.dev>
In-Reply-To: <157940@nixpkgs.nixlore.dev>
References: <157940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157940#issuecomment-1036272557
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You see, especially "web apps" which are javascript-heavy, seem to be affected.

Hmm i tried discord and the news website (had vivaldi translate it for me as well) on the latest vivaldi release, both are rather smooth and didn't cause any crash. I often run several different profiles for personal and work use, using webapps like outlook gmail/gsuite, overleaf etc. My preliminary testing didn't show any problem, I will update afterwards should there be any crashes.

I have the following flags enabled as well:
`--enable-gpu-rasterization --enable-zero-copy --ignore-gpu-blocklist --enable-features=VaapiVideoDecoder,CanvasOopRasterization,UseSkiaRenderer --disable-features=Vulkan`

On top of those flags, I have set both `proprietaryCodecs` and `enableWidevine` to true.

Perhaps you can make a backup of `~/.config/vivaldi` and start with a new profile for testing to eliminate the upgrade issues?
