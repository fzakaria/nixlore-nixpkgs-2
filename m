From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossutil: init at 1.7.6
Date: Wed, 11 Aug 2021 14:13:16 +0000
Message-ID: <133413.rc686872538@nixpkgs.nixlore.dev>
In-Reply-To: <133413.patch.919b365d14e7@nixpkgs.nixlore.dev>
References: <133413@nixpkgs.nixlore.dev> <133413.patch.919b365d14e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133413#discussion_r686872538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ossutil/default.nix b/pkgs/tools/admin/ossutil/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  # this patch is required to add go mods to fetch dependencies
> +  patches = [
> +    (
> +      fetchpatch {
> +        url = "https://github.com/aliyun/ossutil/commit/64067e979fb24ffb198a0c4eca718e81b63f514e.patch";
> +        sha256 = "2pn0BcbNNL+iMema54LRpG/ca5kyDugLIZQ/TMhYG/8=";
> +      }
> +    )

```suggestion
    (fetchpatch {
      url = "https://github.com/aliyun/ossutil/commit/64067e979fb24ffb198a0c4eca718e81b63f514e.patch";
      sha256 = "2pn0BcbNNL+iMema54LRpG/ca5kyDugLIZQ/TMhYG/8=";
    })
```
