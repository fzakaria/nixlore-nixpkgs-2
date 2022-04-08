From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.libglvnd: fails to build. libtool func__fatal_error command not found
Date: Fri, 08 Apr 2022 08:53:01 +0000
Message-ID: <157665.c1092616762@nixpkgs.nixlore.dev>
In-Reply-To: <157665@nixpkgs.nixlore.dev>
References: <157665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157665#issuecomment-1092616762
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee [according to the upstream maintainers](https://gitlab.freedesktop.org/glvnd/libglvnd/-/issues/212#note_677406), it doesn't make sense for libglvnd to be a static library.  So unless they're missing something, I don't think we should try to trick it into building anyway.  What is your overall goal?
