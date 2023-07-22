From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 22 Jul 2023 11:44:45 +0000
Message-ID: <244326.rc1271286125@nixpkgs.nixlore.dev>
In-Reply-To: <244326.patch.b90555efe6e5@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.patch.b90555efe6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1271286125
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/default.nix b/pkgs/applications/misc/rtfm/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  crystal-docs = fetchurl {
> +    url = "https://github.com/crystal-lang/crystal/releases/download/${crystal_doc_version}/crystal-${crystal_doc_version}-docs.tar.gz";
> +    hash = "sha256-OC36durhxEh/OYztjS4r9JSqpqL8f8At7+bFXQQrzhM=";
> +  };
> +
> +  patches = [
> +    ./make.patch

Could you please add a comment on why this patch is required, for each patch in this list?
