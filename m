From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_legacy390.settings: fix build
Date: Tue, 02 Aug 2022 13:26:05 +0000
Message-ID: <184654.c1202557657@nixpkgs.nixlore.dev>
In-Reply-To: <184654@nixpkgs.nixlore.dev>
References: <184654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184654#issuecomment-1202557657
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done

enableParallelBuilding, makeFlags is part of configure phase. (it comes before build)
