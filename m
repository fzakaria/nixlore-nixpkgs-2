From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hardening default for pkgsMusl to reenable -pie
Date: Sun, 04 Jul 2021 15:36:04 +0000
Message-ID: <101606.c873612883@nixpkgs.nixlore.dev>
In-Reply-To: <101606@nixpkgs.nixlore.dev>
References: <101606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101606#issuecomment-873612883
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke GHC on musl, see writeup here:

https://github.com/NixOS/nixpkgs/issues/129247#issuecomment-873612621
