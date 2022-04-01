From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Update nodePackages with node2nix 1.10.0
Date: Fri, 01 Apr 2022 15:18:13 +0000
Message-ID: <146440.c1086028133@nixpkgs.nixlore.dev>
In-Reply-To: <146440@nixpkgs.nixlore.dev>
References: <146440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146440#issuecomment-1086028133
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes node2nix when using Node.js >= 15, right?
Since electron 14, which is the last version supporting Node.js 14, is now EOL (https://github.com/NixOS/nixpkgs/pull/166825), we should really try to get this merged.
cc @prusnak @teutat3s
