From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Thu, 22 Jul 2021 07:30:07 +0000
Message-ID: <130827.c884710438@nixpkgs.nixlore.dev>
In-Reply-To: <130827@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#issuecomment-884710438
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also wonder whether libtgvoip's dlopen calls work or not

I'm not familiar with the code, but when would they be called? How can I test it?
I tried some voice chat but seems no error log related to `asound` or `libpulse` is printed.
