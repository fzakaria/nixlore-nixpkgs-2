From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] raft-canonical: 0.16.0 -> 0.17.1
Date: Mon, 30 Jan 2023 13:42:50 +0000
Message-ID: <213406.c1408653655@nixpkgs.nixlore.dev>
In-Reply-To: <213406@nixpkgs.nixlore.dev>
References: <213406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213406#issuecomment-1408653655
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think is safe to merge it, `lxd` builds and the tests pass. 
The only breaking change is `raft_uv_init` which is addressed by dqlite 1.14.0.
