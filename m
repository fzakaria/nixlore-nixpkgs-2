From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapack: enable tests & remove python dependency
Date: Sat, 13 Feb 2021 20:17:56 +0000
Message-ID: <113021.c778672508@nixpkgs.nixlore.dev>
In-Reply-To: <113021@nixpkgs.nixlore.dev>
References: <113021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113021#issuecomment-778672508
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests only segfault for me if I add `-DCMAKE_Fortran_FLAGS=-frecursive`, so I omitted it here.
