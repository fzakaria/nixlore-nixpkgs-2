From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: failed to load iris driver due to glibc
Date: Tue, 14 Feb 2023 19:59:30 +0000
Message-ID: <216361.c1430301650@nixpkgs.nixlore.dev>
In-Reply-To: <216361@nixpkgs.nixlore.dev>
References: <216361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216361#issuecomment-1430301650
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yesterday on nixpkgs `master` we did a major upgrade of the default gcc (and thus `libstdc++`), so even a few commits apart can do that.

EDIT: such major changes can't happen when following stable nixpkgs, for example.
