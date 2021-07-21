From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux updates 2021-07-20 (CVE-2021-33909)
Date: Wed, 21 Jul 2021 10:58:31 +0000
Message-ID: <130807.c884098217@nixpkgs.nixlore.dev>
In-Reply-To: <130807@nixpkgs.nixlore.dev>
References: <130807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130807#issuecomment-884098217
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the hardened linux kernel build failing because of this PR? The build log looks like that could have happened sometime in the past. In any case: Is it a blocker for this PR? If a stable update of the kernel versions breaks the hardened kernel it should probably be decoupled and marked as known vulnerable.
