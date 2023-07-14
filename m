From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: make rust jemalloc-sys use nixpkgs jemalloc build
Date: Fri, 14 Jul 2023 12:39:25 +0000
Message-ID: <243324.c1635805750@nixpkgs.nixlore.dev>
In-Reply-To: <243324@nixpkgs.nixlore.dev>
References: <243324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243324#issuecomment-1635805750
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More difficult than I thought because some packages (where the `unprefixed_jemalloc_on_supported_platforms` feature is enabled) are not allowed to have the `_rjem_` prefix depending on the platform.
