From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Tue, 22 Dec 2020 19:04:18 +0000
Message-ID: <105439.c749721812@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-749721812
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I would really prefer fixing this on darwin than marking it as broken. Whatever I tried, either it failed finding standard header files, or it ran into the linker issue...

Yea it's bad that it's broken. I wouldn't be able to adopt this version at work since most devs are using Macs. Did you try to revert https://github.com/NixOS/nixpkgs/commit/473b341fb1aa01c23eb0ed942a03463cf029e21b? If that works, can you try setting up ldflags to include the `-macosx_version_min 10.12` option?
