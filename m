From: "jtobin" <jtobin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kjv: 2018-12-25 -> 2021-03-11
Date: Sun, 04 Jul 2021 10:31:07 +0000
Message-ID: <129227.rc663482481@nixpkgs.nixlore.dev>
In-Reply-To: <129227.patch.6461cc71c37e@nixpkgs.nixlore.dev>
References: <129227@nixpkgs.nixlore.dev> <129227.patch.6461cc71c37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129227#discussion_r663482481
X-GitHub-Login: jtobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -1,43 +1,41 @@
> [...]
> -
> -add-install-target = fetchpatch {
> -  url = patch-base + "f4ad73539eb73f1890f4b791d8d38dd95900a4a4.patch";
> -  sha256 = "1yzj72i5fkzn2i4wl09q6jx7nwn2h4jwm49fc23nxfwchzar9m1q";
> -};
> +  add-apocrypha = fetchpatch {
> +    url = patchPrefix + "3f5cc5cbb7b5a94d5dd8b17a450fac4a3e162a32.patch";
> +    sha256 = "sha256-5xxeem3Fg1C0L+zp7Ks/T+3dSXLjpXcM5morLFQYk74=";

I guess this works, but should it be `hash = ..`?
