From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtest: 1.12.1 -> 1.13.0
Date: Wed, 10 May 2023 11:24:32 +0000
Message-ID: <228209.c1542005906@nixpkgs.nixlore.dev>
In-Reply-To: <228209@nixpkgs.nixlore.dev>
References: <228209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228209#issuecomment-1542005906
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we should revert this PR from 23.05.  Just one glance at the announcement shows breaking change which caused this issue:
> GoogleTest now requires at least C++14

Breaking changes aren't allowed now (and weren't around merge time), as seen in https://github.com/NixOS/nixpkgs/issues/223562

/cc https://github.com/NixOS/nixpkgs/pull/231026
