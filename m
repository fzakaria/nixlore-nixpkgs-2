From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Sun, 28 Mar 2021 21:32:43 +0000
Message-ID: <117545.c808962730@nixpkgs.nixlore.dev>
In-Reply-To: <117545@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#issuecomment-808962730
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package can be compiled & run on Darwin btw, although the actual LaTeX characters wouldn't display (missing dependency at runtime maybe? I don't know). It may also need a different `sha256` on Darwin so maintainability would be pretty *meh*. You can leave it as `platforms.linux` if you don't want to bother with that, even the dev recommends another app for macOS afaict.
