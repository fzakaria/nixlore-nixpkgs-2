From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix 2.4: include lowdown in both buildInputs and nativeBuildInputs.
Date: Sun, 20 Dec 2020 14:20:33 +0000
Message-ID: <107163.c748613967@nixpkgs.nixlore.dev>
In-Reply-To: <107163@nixpkgs.nixlore.dev>
References: <107163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107163#issuecomment-748613967
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about adding `strictDeps = true` to prevent future regressions of this kind?
