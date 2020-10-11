From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop: Needs libwebrtc for video calls (or crashes)
Date: Sun, 11 Oct 2020 18:15:52 +0000
Message-ID: <98994.c706745187@nixpkgs.nixlore.dev>
In-Reply-To: <98994@nixpkgs.nixlore.dev>
References: <98994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98994#issuecomment-706745187
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [building-cmake.md](https://github.com/telegramdesktop/tdesktop/blob/04855f1697e41ed2a06e5fb07a4143da53b5065b/docs/building-cmake.md) of tdesktop, libwebrtc is built from [tg_owt](https://github.com/desktop-app/tg_owt) which seems to be another fork of libwebrtc.

Why do Arch patch cmake files to replace it? Would it be easier for us to use tg_owt?

EDIT: Oops, I want to post this under #100062 but opened a wrong tab. :( Well, same author. @mkg20001
