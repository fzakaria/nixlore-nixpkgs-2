From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Wed, 22 Mar 2023 07:49:39 +0000
Message-ID: <221321.c1479053814@nixpkgs.nixlore.dev>
In-Reply-To: <221321@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#issuecomment-1479053814
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few last questions 🧐.
1. [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
> Pull requests should not be squash merged in order to keep complete commit messages and GPG signatures intact and must not be when the change doesn't make sense as a single commit.

Should I squash all the commits into one and keep the commit messages, or should I just squash my commits and keep yours separately?

2. Now service is working well, but it feels a little bit of magic for me, especially these two things: `KEYD_SOCKET = "/run/keyd/keyd.sock"` and `"char-input rw"`. Where did you find information about them? Recursive search inside the keyd repo hasn't found any mentions for `KEYD_SOCKET` only `SOCKET_PATH` inside Makefile. Also, `char-input rw` sounds intuitive but in google I can't find any related information. There is about [`char-rtc`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#ProtectClock=) but there is no about `char-input`.
