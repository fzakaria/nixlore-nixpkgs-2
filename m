From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Wed, 08 Sep 2021 18:31:29 +0000
Message-ID: <133431.c915473366@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#issuecomment-915473366
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You want (me) to cancel the outdated builds, right?

I also restricted the platforms to just x86-linux, so that the bash-upgrade jobset can pre-test on aarch64-linux... assuming that most of the issues would be the same on both platforms (Hydra's capacity is limited).
