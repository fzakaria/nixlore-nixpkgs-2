From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: ffmpeg with --enable-libsmbclient breaks libusbmuxd
Date: Sun, 12 Mar 2023 14:25:34 +0000
Message-ID: <220837.c1465213386@nixpkgs.nixlore.dev>
In-Reply-To: <220837@nixpkgs.nixlore.dev>
References: <220837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220837#issuecomment-1465213386
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an ..interesting error. OBS shouldn't be using ffmpeg-full though, that's a bug.

You should be able to work around the bug using `obs-studio.override { ffmpeg_4 = pkgs.ffmpeg_4; }`.
