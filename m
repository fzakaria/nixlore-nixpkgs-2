From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 8.6p1 -> 8.7p1
Date: Thu, 23 Sep 2021 07:23:25 +0000
Message-ID: <134996.c925563861@nixpkgs.nixlore.dev>
In-Reply-To: <134996@nixpkgs.nixlore.dev>
References: <134996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134996#issuecomment-925563861
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For those that are here and confused, like me, upgrading OpenSSH is part of a large PR: https://github.com/NixOS/nixpkgs/pull/138268/files#diff-fbd0ca212b891d3802dedf0e701569bf8cd566953a17e8e3efeca59365705c70

Not completely. Openssh had an own [pr](https://github.com/NixOS/nixpkgs/pull/134982), but as many things depend on openssh this pr was against staging to prevent mass rebuilds. That's why you find it in the mass rebuild staging to master pr.
