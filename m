From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS autoexpand doesn't work
Date: Sat, 26 Jun 2021 10:09:19 +0000
Message-ID: <106745.c868979463@nixpkgs.nixlore.dev>
In-Reply-To: <106745@nixpkgs.nixlore.dev>
References: <106745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106745#issuecomment-868979463
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this is a limitation of zfs w.r.t. to partition expanding rather than a bug we introduced in NixOS: https://github.com/openzfs/zfs/issues/11346#issuecomment-868979410
