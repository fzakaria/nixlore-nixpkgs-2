From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 09:36:08 +0000
Message-ID: <119132.rc611475702@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611467625@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611467625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611475702
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mobilizon.nix b/nixos/tests/mobilizon.nix
> @@ -0,0 +1,24 @@
> +import ./make-test-python.nix ({ lib, ...}:

Oh, I see! This seems like something we definitely want to do. I think it would be best to do it directly in the package derivation, or even better, to do it in `mixRelease`. I don't know yet if Mobilizon wants a particular test environment
