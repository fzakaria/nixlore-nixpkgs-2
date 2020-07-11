From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] fontconfig_210: mark as insecure
Date: Sat, 11 Jul 2020 14:58:26 +0000
Message-ID: <92921.c657076426@nixpkgs.nixlore.dev>
In-Reply-To: <92921@nixpkgs.nixlore.dev>
References: <92921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92921#issuecomment-657076426
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discovered in https://github.com/NixOS/nixpkgs/pull/92919#issuecomment-657076056, we might end up removing the 2.10 fontconfig generation in master with https://github.com/NixOS/nixpkgs/pull/73795.

It'd probably be fine to backport that commit for 20.03 (and then cherry-pick the "mark package as insecure" commit from here), but we can't mark it as insecure for now here or on master.
