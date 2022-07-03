From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: label the ephemeral coreutils-stage4 package"
Date: Sun, 03 Jul 2022 06:09:28 +0000
Message-ID: <179961.c1173019188@nixpkgs.nixlore.dev>
In-Reply-To: <179961@nixpkgs.nixlore.dev>
References: <179961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179961#issuecomment-1173019188
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't look urgent to me, so why target `staging-next`?

To prevent the commit-being-reverted from making it to `master`.

If there is no risk of that happening I can change the base branch back to `staging`.
