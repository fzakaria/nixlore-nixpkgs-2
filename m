From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Sat, 15 Jul 2023 16:19:01 +0000
Message-ID: <225401.c1636815115@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1636815115
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not as an extensive review, but I am curious if there is good reasoning for why the PR is formulated as  `(finalAttrs: {src.rev = finalAttrs.version;})` over the more traditional `rec {src.rev = version;}`? While I am aware that `rec` is not universally liked as a standard, I am curious if this choice was made due to something internal to how `buildPhpProject` functions, or if it was a preference you made?
