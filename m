From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: 2.0.14 -> 2.0.16
Date: Tue, 12 Oct 2021 13:58:52 +0000
Message-ID: <133597.r777424048@nixpkgs.nixlore.dev>
In-Reply-To: <133597@nixpkgs.nixlore.dev>
References: <133597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133597#pullrequestreview-777424048
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This increases closure size of an environment with ffmpeg, pipewire and an SDL2-dependent package (i.e. scrcpy) by 30M. Probably not something we'd want.
