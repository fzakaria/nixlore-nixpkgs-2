From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS kernel modules have ballooned in size
Date: Sun, 17 Oct 2021 05:06:57 +0000
Message-ID: <140851.c945050748@nixpkgs.nixlore.dev>
In-Reply-To: <140851@nixpkgs.nixlore.dev>
References: <140851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140851#issuecomment-945050748
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stripping debug info prior to compression seems to solve the issue: https://github.com/NixOS/nixpkgs/pull/141942
