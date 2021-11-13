From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeep: fix darwin build
Date: Sat, 13 Nov 2021 08:40:58 +0000
Message-ID: <145452.c967830612@nixpkgs.nixlore.dev>
In-Reply-To: <145452@nixpkgs.nixlore.dev>
References: <145452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145452#issuecomment-967830612
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we also always pass `--target`: https://github.com/NixOS/nixpkgs/blob/6d3f429a203fac36639cf89d3cf85e5d74fe7d14/pkgs/build-support/rust/hooks/cargo-build-hook.sh#L24
