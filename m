From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Thu, 24 Nov 2022 15:13:20 +0000
Message-ID: <202526.c1326578212@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1326578212
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `x86-64-v2` (this PR) should be safe-ish to enable and brings a good performance boost.
> 
> I think Arch uses `x86-64-v3` (`haswell`), but maybe this is too much.

AFAIK, most of Arch packages are still using `x86-64`, though `x86_64_v3` architecture was added to [devtools](https://gitlab.archlinux.org/archlinux/devtools). [The RFC](https://gitlab.archlinux.org/archlinux/rfcs/-/blob/master/rfcs/0002-march.rst) is to keep both `x86_64` and `x86_64_v3` packages, instead of bumping the default architecture.
