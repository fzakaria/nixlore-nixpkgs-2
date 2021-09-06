From: "rui314" <rui314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mold: 0.9.2 -> 0.9.3, apply patch: "Intercept all invocations of ld, ld.gold or ld.lld"
Date: Mon, 06 Sep 2021 04:14:37 +0000
Message-ID: <131830.c913324672@nixpkgs.nixlore.dev>
In-Reply-To: <131830@nixpkgs.nixlore.dev>
References: <131830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131830#issuecomment-913324672
X-GitHub-Login: rui314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that mold 0.9.4 can't be built on Darwin per se, and even if you can, it can't be used to create macOS binaries. It can only create ELF (Linux) binaries. So you can use it for cross compilation but not for macOS native development.
