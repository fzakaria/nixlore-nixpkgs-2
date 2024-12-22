From: "Iluvmagick" <Iluvmagick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python or-tools library looks for dylib in incorrect location on darwin
Date: Sun, 22 Dec 2024 20:43:40 +0000
Message-ID: <246615.c2558592908@nixpkgs.nixlore.dev>
In-Reply-To: <246615@nixpkgs.nixlore.dev>
References: <246615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246615#issuecomment-2558592908
X-GitHub-Login: Iluvmagick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A hack to fix it by @cab404:
adding `DYLD_LIBRARY_PATH = "${pkgs.python3Packages.ortools}/lib/python3.12/site-packages/ortools/.libs"` worked on my Mac.
