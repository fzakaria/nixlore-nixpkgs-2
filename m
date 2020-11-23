From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: remove aarch64 as blocker, fixes #104550
Date: Mon, 23 Nov 2020 16:20:23 +0000
Message-ID: <104679.c732267288@nixpkgs.nixlore.dev>
In-Reply-To: <104679@nixpkgs.nixlore.dev>
References: <104679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104679#issuecomment-732267288
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note I think there is a possibility to increase the priority of a derivation (`meta.schedulingPriority`). In that case we could prioritize this specific blocking job so that whatever capacity there is, is used first for this and then for whatever remains.
