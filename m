From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: init at unstable-2020-12-28
Date: Tue, 29 Dec 2020 14:42:34 +0000
Message-ID: <107878.rc549729410@nixpkgs.nixlore.dev>
In-Reply-To: <107878.patch.9a7a6d99fa91@nixpkgs.nixlore.dev>
References: <107878@nixpkgs.nixlore.dev> <107878.patch.9a7a6d99fa91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107878#discussion_r549729410
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [ SDL2 qtbase gtk3 pkgconfig ];
> +
> +  # GTK3 support: https://github.com/stenzek/duckstation/pull/1344
> +  patches = [
> +    (fetchpatch {
> +      url =
> +        "https://patch-diff.githubusercontent.com/raw/stenzek/duckstation/pull/1344.diff";
> +      sha256 = "0jsdqj2nk1cnnwqfkndpv07zzmmb9jsaq4np17nby2kina0w2byj";

This URL is stable

```suggestion
      url = "https://github.com/stenzek/duckstation/commit/f30addc70dc104e5dfcafd25e3e9ab6fd792a341.patch";
      sha256 = "TODO";
```
