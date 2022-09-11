From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: convert patchPhase to postPatch
Date: Sun, 11 Sep 2022 19:20:14 +0000
Message-ID: <190790.rc967876054@nixpkgs.nixlore.dev>
In-Reply-To: <190790.r1103344404@nixpkgs.nixlore.dev>
References: <190790@nixpkgs.nixlore.dev> <190790.r1103344404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190790#discussion_r967876054
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -34,8 +34,8 @@ EOF
>  }
>  
>  # After unpacking and applying patches, check that the Cargo.lock matches our
> -# src package. Note that we do this after the patchPhase, because the
> -# patchPhase may create the Cargo.lock if upstream has not shipped one.
> +# src package. Note that we do this after the postPatch, because the
> +# postPatch may create the Cargo.lock if upstream has not shipped one.

This comment was accurate before.
