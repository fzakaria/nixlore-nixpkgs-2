From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djv: init at 2.0.8-unstable-2021-07-31
Date: Mon, 02 Aug 2021 18:32:27 +0000
Message-ID: <132309.rc681185961@nixpkgs.nixlore.dev>
In-Reply-To: <132309.rc680820262@nixpkgs.nixlore.dev>
References: <132309@nixpkgs.nixlore.dev> <132309.rc680820262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132309#discussion_r681185961
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djv/default.nix b/pkgs/applications/graphics/djv/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +      sed -i '/list(APPEND DJV_THIRD_PARTY_DEPS ZLIB)/d' \
> +          CMakeLists.txt
> +      sed -i '/list(APPEND DJV_THIRD_PARTY_DEPS PNG)/d' \
> +          CMakeLists.txt
> +      sed -i '/list(APPEND DJV_THIRD_PARTY_DEPS FreeType)/d' \
> +          CMakeLists.txt
> +      sed -i '/list(APPEND DJV_THIRD_PARTY_DEPS OCIO)/d' \
> +          CMakeLists.txt

Applied.
