From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 11:08:50 +0000
Message-ID: <138080.rc713833113@nixpkgs.nixlore.dev>
In-Reply-To: <138080.rc713613975@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.rc713613975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713833113
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -0,0 +1,121 @@
> [...]
> +      repo = "nix-py-dev-oil";
> +      rev = "v0.8.12";
> +      hash = "sha256-/EvwxL201lGsioL0lIhzM8VTghe6FuVbc3PBJgY8c8E=";
> +    };
> +    patches = [
> +      "${patchSrc}/0001-add_setup_py.patch"
> +      "${patchSrc}/0002-add_MANIFEST_in.patch"
> +      "${patchSrc}/0004-disable-internal-py-yajl-for-nix-built.patch"

It could! The upstream still has pretty high velocity and I only bump against it when resholve is in a fairly stable spot, so the update cycles can take a lot of iterating. I learned from earlier self-owns that the update process is simpler if I collapse all of the changes into the same form/process, even when some of them are individually a bit more work in that form. Fewer decisions. More context for reconciling shifts. Simpler notes-to-self to walk me through the update process every several months. Etc. :)
