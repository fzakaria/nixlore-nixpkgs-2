From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] R 4.2.0
Date: Fri, 06 May 2022 16:33:42 +0000
Message-ID: <171597.c1119796423@nixpkgs.nixlore.dev>
In-Reply-To: <171597@nixpkgs.nixlore.dev>
References: <171597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171597#issuecomment-1119796423
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system (x64 NixOS), calling `.jinit` (which is called by  `.jpackage`) causes a CPU-bound indefinite hang, similar to https://github.com/s-u/rJava/issues/272 at the line `xr <- .External(RinitJVM, boot.classpath, parameters)`.
