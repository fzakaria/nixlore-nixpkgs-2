From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mg,oed,oksh: fix cross-compilation
Date: Wed, 20 Apr 2022 23:27:37 +0000
Message-ID: <169428.c1104549765@nixpkgs.nixlore.dev>
In-Reply-To: <169428@nixpkgs.nixlore.dev>
References: <169428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169428#issuecomment-1104549765
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try
`  depsBuildBuild = [ buildPackages.stdenv.cc ];`
Unconditionally
