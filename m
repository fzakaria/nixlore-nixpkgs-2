From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: 10 -> 11 on x86-64_darwin
Date: Thu, 14 Apr 2022 08:28:58 +0000
Message-ID: <168093.c1098848004@nixpkgs.nixlore.dev>
In-Reply-To: <168093@nixpkgs.nixlore.dev>
References: <168093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168093#issuecomment-1098848004
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally it's possible to rebase against master and open against it (because it merges with target branch before building) &ndash; or any other branch with enough binaries.  But it's certainly not ideal, especially as people are prone to forget and merge into a wrong branch.
