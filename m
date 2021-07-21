From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Wed, 21 Jul 2021 22:59:48 +0000
Message-ID: <130827.c884550689@nixpkgs.nixlore.dev>
In-Reply-To: <130827@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#issuecomment-884550689
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also wonder whether libtgvoip's dlopen calls work or not:
https://github.com/telegramdesktop/libtgvoip/blob/tdesktop/os/linux/AudioInputALSA.cpp#L26
https://github.com/telegramdesktop/libtgvoip/blob/tdesktop/os/linux/AudioOutputALSA.cpp#L25
https://github.com/telegramdesktop/libtgvoip/blob/tdesktop/os/linux/AudioPulse.cpp#L73
