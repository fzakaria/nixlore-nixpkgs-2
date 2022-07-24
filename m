From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.34-210 -> 2.35-163
Date: Sun, 24 Jul 2022 21:55:02 +0000
Message-ID: <182538.c1193401005@nixpkgs.nixlore.dev>
In-Reply-To: <182538@nixpkgs.nixlore.dev>
References: <182538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182538#issuecomment-1193401005
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bootstraps on `powerpc64le-linux` with a bootstrap-files rebuilt after #181943.  And it looks like it will let us use IEEE-standard `long double` like Fedora 36 does: #170215.
