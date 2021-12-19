From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Sun, 19 Dec 2021 11:33:12 +0000
Message-ID: <147986.c997376209@nixpkgs.nixlore.dev>
In-Reply-To: <147986@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#issuecomment-997376209
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now depends on ~~https://github.com/NixOS/nixpkgs/pull/148647 (staging),~~ https://github.com/NixOS/nixpkgs/pull/148618 (WIP)~~, and https://github.com/NickCao/nixpkgs/commit/851d3bbb1e7dbffe094c6b758a5447045146daa7, the last one is due to libvpx_1_8 still not cross compiling despite https://github.com/NixOS/nixpkgs/pull/126912, however I'm not aware of why we were stuck to libvpx_1_8 in the first place. tracked down to https://github.com/NixOS/nixpkgs/commit/9de3c9749c9d92d94a3b193e708a2e5bde61ceef, which seems innocent, shall we just switch to libvpx?~~
