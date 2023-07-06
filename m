From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: use nixpkgs electron
Date: Thu, 06 Jul 2023 07:13:22 +0000
Message-ID: <241831.c1623115094@nixpkgs.nixlore.dev>
In-Reply-To: <241831@nixpkgs.nixlore.dev>
References: <241831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241831#issuecomment-1623115094
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses the latest version of yarn for building web assets. This isn't supported by any nixpkgs tools. According to this discussion, the current version of yarn is non-deterministic and thus unsuitable for inclusion in nixpkgs: https://github.com/NixOS/nixpkgs/issues/177762

So we probably need to continue using the pre-built web assets and associated binaries.
