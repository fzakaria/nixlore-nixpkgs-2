From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Thu, 26 Nov 2020 13:27:44 +0000
Message-ID: <101447.c734298273@nixpkgs.nixlore.dev>
In-Reply-To: <101447@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#issuecomment-734298273
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://trac.sagemath.org/ticket/22191#comment:237, ECL needs to be patched to fix the SIGFPE crashes. The sage repository also has a few other ECL patches that were added after it was upgraded to version 20.4.24: https://git.sagemath.org/sage.git/log/build/pkgs/ecl/patches
