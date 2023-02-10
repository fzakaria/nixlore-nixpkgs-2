From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: improve cargoHash instructions
Date: Fri, 10 Feb 2023 12:22:22 +0000
Message-ID: <215661.rc1102704129@nixpkgs.nixlore.dev>
In-Reply-To: <215661.patch.eaa412c15c73@nixpkgs.nixlore.dev>
References: <215661@nixpkgs.nixlore.dev> <215661.patch.eaa412c15c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215661#discussion_r1102704129
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -61,14 +61,15 @@ cargoSetupPostPatchHook() {
>        fi
>  
>        echo
> -      echo "ERROR: cargoSha256 is out of date"
> +      echo "ERROR: cargoHash or cargoSha256 is out of date"

I'd argue that this change could be in the same commit, assuming you mention it.
