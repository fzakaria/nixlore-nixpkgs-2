From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa doesn't cross-compile anymore
Date: Tue, 07 Sep 2021 14:52:43 +0000
Message-ID: <136926.c914373157@nixpkgs.nixlore.dev>
In-Reply-To: <136926@nixpkgs.nixlore.dev>
References: <136926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136926#issuecomment-914373157
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that `llvm-config` is an aarch64 executable, so it can't work when cross-compiling from x86_64.
