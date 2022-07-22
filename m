From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: inherit {cross,local}System
Date: Fri, 22 Jul 2022 06:16:45 +0000
Message-ID: <175484.c1192223075@nixpkgs.nixlore.dev>
In-Reply-To: <175484@nixpkgs.nixlore.dev>
References: <175484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175484#issuecomment-1192223075
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this PR caused hydra to silentry drop all the `stdenvBootstrapTools` jobs as it's an empty attrset now, Proposed possible fix: https://github.com/NixOS/nixpkgs/pull/182058
