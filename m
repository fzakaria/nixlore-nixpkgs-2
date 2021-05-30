From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-05-17 -> 2021-05-31
Date: Sun, 30 May 2021 03:12:55 +0000
Message-ID: <124296.rc642011269@nixpkgs.nixlore.dev>
In-Reply-To: <124296.patch.7cdccfafb72c@nixpkgs.nixlore.dev>
References: <124296@nixpkgs.nixlore.dev> <124296.patch.7cdccfafb72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124296#discussion_r642011269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -6,32 +6,16 @@
> [...]
> +    sha256 = "sha256-senRlMrv2dQBbsyqDgydxcXAhRl04iQ3x3wIzxTRnnI=";
>    };
>  
> -  patches = [
> -    # Revert updates which require rust 1.52.0.
> -    # We currently have rust 1.51.0 in nixpkgs.
> -    # https://github.com/rust-analyzer/rust-analyzer/pull/8718
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
