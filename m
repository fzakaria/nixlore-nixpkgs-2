From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: inherit from __splicedPackages to fix cross
Date: Mon, 01 May 2023 07:18:17 +0000
Message-ID: <220374.c1529431498@nixpkgs.nixlore.dev>
In-Reply-To: <220374@nixpkgs.nixlore.dev>
References: <220374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220374#issuecomment-1529431498
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin this change may cause murmur to rebuild QT5 unnecessarily again if set to `environment.noXlibs = true;`?
