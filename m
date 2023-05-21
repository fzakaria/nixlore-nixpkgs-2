From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: nodejs_14 -> nodejs_18.
Date: Sun, 21 May 2023 22:36:59 +0000
Message-ID: <233296.c1556312940@nixpkgs.nixlore.dev>
In-Reply-To: <233296@nixpkgs.nixlore.dev>
References: <233296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233296#issuecomment-1556312940
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius: fixed.

It seems that something is missing in the binwrap patching hook though, this is the second package to need this additional manual patch. We'd need to investigate that at some point.
