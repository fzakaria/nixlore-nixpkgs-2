From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heh: init at 0.4.1
Date: Sun, 06 Aug 2023 01:24:53 +0000
Message-ID: <246402.rc1285140704@nixpkgs.nixlore.dev>
In-Reply-To: <246402.patch.231f561d78ad@nixpkgs.nixlore.dev>
References: <246402@nixpkgs.nixlore.dev> <246402.patch.231f561d78ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246402#discussion_r1285140704
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/heh/default.nix b/pkgs/applications/editors/heh/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-IIF/bkTLwR8pCs/hJ625T3NsiKf/6Zf1cW2i4lsiK4U=";
> +  };
> +
> +  cargoHash = "sha256-tDvqaNVuzv1BlS/oNI1D/WV1b5uHreT3Ak/6ruqKXQc=";
> +
> +  meta = with lib; {
> +    description = "A cross-platform terminal UI used for modifying file data in hex or ASCII.";
> +    homepage = "https://github.com/${src.owner}/${src.repo}";

Please use the raw URL, so it can easily be opened. The `rev` is fine for the `changelog`.
