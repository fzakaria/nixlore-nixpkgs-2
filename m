From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang incorrectly includes glibc include dir with `-nostdlibinc`
Date: Tue, 24 Oct 2023 22:53:42 +0000
Message-ID: <259397.c1778179357@nixpkgs.nixlore.dev>
In-Reply-To: <259397@nixpkgs.nixlore.dev>
References: <259397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259397#issuecomment-1778179357
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anna328p yes that's my assumption as well.
I've worked around this for now by using `clang.cc` and specifying the resource directory manually. This works well enough for me.
