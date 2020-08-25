From: "jnsaff" <jnsaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_testing_bcachefs: 5.3 -> 5.7
Date: Tue, 25 Aug 2020 08:33:16 +0000
Message-ID: <91749.c679885988@nixpkgs.nixlore.dev>
In-Reply-To: <91749@nixpkgs.nixlore.dev>
References: <91749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91749#issuecomment-679885988
X-GitHub-Login: jnsaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this https://github.com/NixOS/nixpkgs/pull/96251 to the latest commits both on the kernel and bcachefs-tools side. On the tools side I also fixed the pytest issue upstream and got it merged so this should not fail any more (at least it doesn't on my machine and also in Travis connected to the upstream repo). I totally ripped off the other improvements from this PR.
