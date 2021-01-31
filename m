From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sun, 31 Jan 2021 07:45:16 +0000
Message-ID: <105026.c770341696@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-770341696
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed my issue with python by turning `-macosx_version_min` to `11.0`:

* https://github.com/bobrik/nixpkgs/commit/d253a0ce7447d82605f2347d1ba82ad921986d2d

https://github.com/thefloweringash/nixpkgs/commit/93b8881ae646956eeb9d06d7123ae69cdc321625 is definitely a better way to address this, except I'm not sure that `10.16` is the right default for `aarch64-darwin`, as opposed to `11.0`.
