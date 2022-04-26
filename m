From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: include powerpc64le on doCheck=false list
Date: Tue, 26 Apr 2022 22:13:45 +0000
Message-ID: <170198.c1110302251@nixpkgs.nixlore.dev>
In-Reply-To: <170198@nixpkgs.nixlore.dev>
References: <170198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170198#issuecomment-1110302251
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately #170402 does not help here; the test failure is not due to powerpc64le's non-IEEE `long double`.
