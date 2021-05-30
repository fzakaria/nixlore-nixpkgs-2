From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] sageWithDoc: fix documentation symlinks
Date: Sun, 30 May 2021 23:39:46 +0000
Message-ID: <124984.c851079865@nixpkgs.nixlore.dev>
In-Reply-To: <124984@nixpkgs.nixlore.dev>
References: <124984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124984#issuecomment-851079865
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @omasanori! Thanks for helping here :) Unfortunately, ofBorg will always time out when building `sageWithDoc` because most of the actual docbuilding in Sage is single-threaded. I've run nixpkgs-review for the exact same patch (also on release-21.05) in #124886, if it helps.
