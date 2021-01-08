From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium build fails, No space left on device
Date: Fri, 08 Jan 2021 22:55:24 +0000
Message-ID: <100281.c757038292@nixpkgs.nixlore.dev>
In-Reply-To: <100281@nixpkgs.nixlore.dev>
References: <100281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100281#issuecomment-757038292
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could have been the inode limit for `/tmp`, which should be fixed by https://github.com/NixOS/nixpkgs/pull/107497 (just merged).
