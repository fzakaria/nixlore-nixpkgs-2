From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: 0.35.2 -> 0.36.0
Date: Tue, 30 May 2023 16:30:17 +0000
Message-ID: <225990.c1568735066@nixpkgs.nixlore.dev>
In-Reply-To: <225990@nixpkgs.nixlore.dev>
References: <225990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225990#issuecomment-1568735066
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do NOT backport this to stable nixos, it seems there is a [bug with zellij](https://github.com/zellij-org/zellij/issues/2495) (not yet sure whether this is nixos related or a more general bug) that causes zellij to increase the load dramatically and crash.
