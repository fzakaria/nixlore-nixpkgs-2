From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: don't compress by ZSTD on 32-bit
Date: Sat, 03 Apr 2021 12:55:50 +0000
Message-ID: <118386.c812861798@nixpkgs.nixlore.dev>
In-Reply-To: <118386@nixpkgs.nixlore.dev>
References: <118386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118386#issuecomment-812861798
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is triggered by using 32-bit `zstd` tool, so x86_64 buildPlatform shouldn't run into this.
