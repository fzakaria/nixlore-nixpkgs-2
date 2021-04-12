From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 09:27:13 +0000
Message-ID: <119132.rc611469286@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611467625@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611467625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611469286
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mobilizon.nix b/nixos/tests/mobilizon.nix
> @@ -0,0 +1,24 @@
> +import ./make-test-python.nix ({ lib, ...}:

Could you expand on what you mean by "from the repo"? Do you mean not using Elixir releases, or not using the NixOS module?
