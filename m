From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to use non-glibc nss modules when setting services.nscd.package = pkgs.unscd;
Date: Thu, 13 Oct 2022 20:04:33 +0000
Message-ID: <193535.c1278120079@nixpkgs.nixlore.dev>
In-Reply-To: <193535@nixpkgs.nixlore.dev>
References: <193535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193535#issuecomment-1278120079
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/194916/commits/6eed70ce4c559bbaff078907d8145f966c8f2ea4 from https://github.com/NixOS/nixpkgs/pull/194916 provides a reproducer for this. I think it's a general unscd problem.
