From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Account for NIX_LDFLAGS and NIX_CFLAGS_LINK in linkType
Date: Thu, 23 Nov 2023 11:45:24 +0000
Message-ID: <253116.c1824284584@nixpkgs.nixlore.dev>
In-Reply-To: <253116@nixpkgs.nixlore.dev>
References: <253116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253116#issuecomment-1824284584
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anybody ends up bisecting to here, your problem might be https://github.com/NixOS/nixpkgs/pull/269429, which was not caused by this PR, just made more prominent by it.
