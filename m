From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetDBus: fix cross compilation
Date: Sat, 20 Jun 2020 00:30:51 +0000
Message-ID: <91134.c646906537@nixpkgs.nixlore.dev>
In-Reply-To: <91134@nixpkgs.nixlore.dev>
References: <91134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91134#issuecomment-646906537
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's another build failure before that (in libgpg-error, see #91016), but after a revert of 683004d092e6c4b5dc68d40684e8ecf65c87c1fc, `perlPackages.NetDBus` actually compiles for cross.
