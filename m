From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Sat, 11 Sep 2021 13:05:08 +0000
Message-ID: <130847.rc706610940@nixpkgs.nixlore.dev>
In-Reply-To: <130847.patch.b32f827d2437@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev> <130847.patch.b32f827d2437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#discussion_r706610940
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -27,13 +39,23 @@ buildPythonApplication rec {
> [...]
> +    #dotty-dict # See https://pypi.org/project/qmk-dotty-dict/
> +    qmk-dotty-dict
>      hid
>      hjson
>      jsonschema
>      milc
>      pygments
> +    pyrsistent

https://github.com/NixOS/nixpkgs/pull/136976 updated qmk in Nixpkgs and it looks like pyrsistent is no longer needed: https://github.com/qmk/qmk_cli/commit/8e1de7491882cccaa7d7c66fbad0c0c0cd059474
