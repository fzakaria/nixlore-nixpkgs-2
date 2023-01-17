From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Tue, 17 Jan 2023 00:34:11 +0000
Message-ID: <205584.c1384698898@nixpkgs.nixlore.dev>
In-Reply-To: <205584@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#issuecomment-1384698898
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `channels` test is once again flaky on aarch64-linux, maybe disable it unconditionally (what we are already doing with the source build) while you are at it.
