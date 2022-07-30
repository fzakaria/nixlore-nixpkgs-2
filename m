From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build of pkgsCross.aarch64-multiplatform.openalSoft with pipewire fails
Date: Sat, 30 Jul 2022 13:30:24 +0000
Message-ID: <183774.c1200158411@nixpkgs.nixlore.dev>
In-Reply-To: <183774@nixpkgs.nixlore.dev>
References: <183774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183774#issuecomment-1200158411
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like those variables aren't even used much, and they should just be using https://cmake.org/cmake/help/latest/module/CheckIncludeFile.html instead?
