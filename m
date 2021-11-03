From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea: add m2_home and m2 variable
Date: Wed, 03 Nov 2021 23:36:09 +0000
Message-ID: <141142.c960295467@nixpkgs.nixlore.dev>
In-Reply-To: <141142@nixpkgs.nixlore.dev>
References: <141142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141142#issuecomment-960295467
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be nicer to pass `extraWrapperArgs` to the `common.nix` instead of overrideAttrs. As overrideAttrs would need to evaluate it twice.
