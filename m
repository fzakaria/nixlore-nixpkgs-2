From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: 4.3.1 -> 4.6.1
Date: Thu, 31 Mar 2022 00:05:01 +0000
Message-ID: <164116.c1083816305@nixpkgs.nixlore.dev>
In-Reply-To: <164116@nixpkgs.nixlore.dev>
References: <164116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164116#issuecomment-1083816305
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it probably is fixable, too. IIRC our toolchain (glibc?) does support 64-bit time on 32-bit platforms by defining some C preprocessor symbol.

How? I'd like to fix it if possible, dropping support for entire 32bit platforms for a time_t seems unreasonable.
