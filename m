From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.22 -> 2.24.0
Date: Sun, 11 Sep 2022 15:45:38 +0000
Message-ID: <189911.r1103321934@nixpkgs.nixlore.dev>
In-Reply-To: <189911@nixpkgs.nixlore.dev>
References: <189911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189911#pullrequestreview-1103321934
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Breaks the build of ffmpeg on aarch64-darwin:

```
ERROR: sdl2 requested but not found
```
