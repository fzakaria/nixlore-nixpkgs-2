From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin{,-web}: 10.7.7 -> 10.8.0
Date: Mon, 13 Jun 2022 11:16:21 +0000
Message-ID: <144082.rc895602711@nixpkgs.nixlore.dev>
In-Reply-To: <144082.patch.b1ff292b1a9f@nixpkgs.nixlore.dev>
References: <144082@nixpkgs.nixlore.dev> <144082.patch.b1ff292b1a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144082#discussion_r895602711
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
> @@ -4,6 +4,27 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
> [...]
> +                           ^
> +      testScriptWithTypes:156: error: Invalid index type "str" for "str"; expected
> +      type "Union[SupportsIndex, slice]"
> +              media_source_id = item_info["MediaSources"][0]["Id"]
> +                                          ^
> +      Found 4 errors in 1 file (checked 1 source file)
> +    */
> +    skipTypeCheck = true;

If you want to fix the typechecking, here is a patch you can apply: https://gist.github.com/minijackson/66f7b1f2b6699005e56d5ef8e5247422

If you don't want to modify your PR, no worries, I can make one afterwards.
