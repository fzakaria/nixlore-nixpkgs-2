From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kermit: fix build
Date: Sat, 26 Dec 2020 20:34:35 +0000
Message-ID: <107658.c751393556@nixpkgs.nixlore.dev>
In-Reply-To: <107658@nixpkgs.nixlore.dev>
References: <107658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107658#issuecomment-751393556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107658` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kermit

Please do not overwrite patchPhase but use postPatch instead.
