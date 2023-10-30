From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quillcpp: init at 3.3.1
Date: Mon, 30 Oct 2023 21:11:54 +0000
Message-ID: <256454.rc1376807293@nixpkgs.nixlore.dev>
In-Reply-To: <256454.patch.a5cd3b366d73@nixpkgs.nixlore.dev>
References: <256454@nixpkgs.nixlore.dev> <256454.patch.a5cd3b366d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256454#discussion_r1376807293
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quillcpp/package.nix b/pkgs/by-name/qu/quillcpp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-pkg-config-lib-and-include-paths.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/odygrd/quill/pull/352.patch";
> +      hash = "sha256-/p+p6OnGybV86r1jMKj+JbaW/JhwMv6Nbj6dzn4p2sQ=";
> +    })

Usually such small patches would be copied into nixpkgs.
