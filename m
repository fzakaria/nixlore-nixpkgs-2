From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qosmic: init at 1.6.0
Date: Sun, 16 Aug 2020 12:34:22 +0000
Message-ID: <95574.rc471107724@nixpkgs.nixlore.dev>
In-Reply-To: <95574.patch.0e725da522e0@nixpkgs.nixlore.dev>
References: <95574@nixpkgs.nixlore.dev> <95574.patch.0e725da522e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95574#discussion_r471107724
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qosmic/default.nix b/pkgs/applications/graphics/qosmic/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  patches = [
> +    ./0000-use-pkg-config.patch
> +    (fetchpatch {
> +      name = "fix-class-QButtonGroup-include-errors-with-Qt-5.11.patch";
> +      url = "https://github.com/bitsed/qosmic/commit/3f6e1ea8d384a124dbc2d568171a4da798480752.patch";
> +      sha256 = "0bp6b759plkqs32nvfpkfvf3qqzc9716k3ycwnjvwabbvpg1xwbl";
> +    })

Could you add comments why each of these is necessary and for the in-tree patch, where does it come from?
