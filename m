From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin{,-web}: 10.7.7 -> 10.8.0
Date: Mon, 13 Jun 2022 20:05:29 +0000
Message-ID: <144082.rc896090186@nixpkgs.nixlore.dev>
In-Reply-To: <144082.rc895602711@nixpkgs.nixlore.dev>
References: <144082@nixpkgs.nixlore.dev> <144082.rc895602711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144082#discussion_r896090186
X-GitHub-Login: jojosch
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

Applied your patch to this PR. Thank you.
