From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gkrellm: add desktop file, maintainer; other fixups
Date: Sun, 14 Feb 2021 04:48:03 +0000
Message-ID: <112767.rc575753031@nixpkgs.nixlore.dev>
In-Reply-To: <112767.patch.12b185c04060@nixpkgs.nixlore.dev>
References: <112767@nixpkgs.nixlore.dev> <112767.patch.12b185c04060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112767#discussion_r575753031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gkrellm/default.nix b/pkgs/applications/misc/gkrellm/default.nix
> @@ -30,6 +31,23 @@ stdenv.mkDerivation rec {
> [...]
> +      comment = "The GNU Krell Monitors";
> +      categories = "System;Monitor;";
> +    })
> +  ];
> +
>    meta = {
>      description = "Themeable process stack of system monitors";
>      longDescription = ''

Last question: Would you mind to add yourself as a maintainer? If not we can squash it.
