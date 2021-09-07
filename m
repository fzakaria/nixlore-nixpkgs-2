From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: ensure nix can fetch data from sandbox
Date: Tue, 07 Sep 2021 15:49:50 +0000
Message-ID: <135689.rc703632931@nixpkgs.nixlore.dev>
In-Reply-To: <135689.rc696670032@nixpkgs.nixlore.dev>
References: <135689@nixpkgs.nixlore.dev> <135689.rc696670032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135689#discussion_r703632931
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-fetch.nix b/nixos/tests/nix-fetch.nix
> @@ -0,0 +1,90 @@
> +import ./make-test-python.nix ({ lib, ... } : {
> +  name = "nixos-generate-config";

ooppps o:)

Thank you!
