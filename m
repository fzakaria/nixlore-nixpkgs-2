From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: fix build with case-sensitive store on Darwin
Date: Fri, 26 May 2023 04:35:44 +0000
Message-ID: <234105.c1563797706@nixpkgs.nixlore.dev>
In-Reply-To: <234105@nixpkgs.nixlore.dev>
References: <234105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234105#issuecomment-1563797706
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch shouldn’t affect users on case-insensitive stores. All it does is change the casing of `foundation` to `Foundation` on a couple of tests. I have submitted a patch upstream as mesonbuild/meson#11820. I updated my PR here to use `fetchpatch` instead of including the patch in nixpkgs.
