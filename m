From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-mirror: 0.13.1 -> 0.13.2
Date: Sun, 13 Aug 2023 06:32:23 +0000
Message-ID: <248531.c1676250417@nixpkgs.nixlore.dev>
In-Reply-To: <248531@nixpkgs.nixlore.dev>
References: <248531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248531#issuecomment-1676250417
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead you should add `pkg-config` to `depsBuildBuild`, as `scdoc` is a build-time dependency that ought to be executed on the build platform.
