From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa: spin libgbm into a separate output
Date: Thu, 16 Mar 2023 08:17:30 +0000
Message-ID: <219534.c1471500192@nixpkgs.nixlore.dev>
In-Reply-To: <219534@nixpkgs.nixlore.dev>
References: <219534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219534#issuecomment-1471500192
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gbm.pc prefix still points at mesa's out. It also did that before though? Not sure we still need to change that.

I don't get what you mean.  On nixpkgs master we do have `${mesa.out}/lib/libgbm.so`.
