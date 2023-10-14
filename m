From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check: fix compilation on cross-compiled musl
Date: Sat, 14 Oct 2023 15:00:01 +0000
Message-ID: <260675.c1762960483@nixpkgs.nixlore.dev>
In-Reply-To: <260675@nixpkgs.nixlore.dev>
References: <260675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260675#issuecomment-1762960483
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still adds `"hardeningDisable": ""` to the derivation for native builds, so I think it will still cause a mass-rebuild. If ofborg says otherwise I'll rebase.
