From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Sat, 24 Sep 2022 16:58:39 +0000
Message-ID: <153147.c1257015961@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1257015961
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any updates on this? The changes as implemented by @aanderse in https://github.com/NixOS/nixpkgs/commit/7556fd748a0ecfa311710aa2a0f07b9ad94a76dc lgtm.
Would be nice to get this merged to get JSON working at all.
Afterwards we can think about migrating the current nixos options to use JSON to allow for https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
