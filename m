From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Thu, 07 Jan 2021 18:03:14 +0000
Message-ID: <107182.rc553493427@nixpkgs.nixlore.dev>
In-Reply-To: <107182.rc553211792@nixpkgs.nixlore.dev>
References: <107182@nixpkgs.nixlore.dev> <107182.rc553211792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182#discussion_r553493427
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bashup-events/default.nix b/pkgs/development/libraries/bashup-events/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      EOF
> +    '';
> +  common = { variant, version, branch, rev, hash, fake ? false, keep }: resholvePackage rec {
> +    # bashup.events doesn't version yet but it has two variants with
> +    # differing features/performance characteristics:
> +    # - branch master: a variant for bash 3.2+
> +    # - branch bash44: a variant for bash 4.4+
> +    pname = "bashup-events${variant}-unstable";

done in c4043d586dff8fd52c47070908607e7ee0f82a0f
