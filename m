From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdeltachat: 1.60.0 -> 1.63.0
Date: Wed, 10 Nov 2021 12:42:38 +0000
Message-ID: <145294.rc746550015@nixpkgs.nixlore.dev>
In-Reply-To: <145294.patch.c571aa7642ed@nixpkgs.nixlore.dev>
References: <145294@nixpkgs.nixlore.dev> <145294.patch.c571aa7642ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145294#discussion_r746550015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -16,33 +16,25 @@
> [...]
>      rev = version;
> -    sha256 = "1agm5xyaib4ynmw4mhgmkhh4lnxs91wv0q9i1zfihv2vkckfm2s2";
> +    sha256 = "1511jh38h7nmn4dpyi1vfxvhybcacc6gavwfifxvb5npirphziga";
>    };
>  
>    patches = [
>      # https://github.com/deltachat/deltachat-core-rust/pull/2589
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
