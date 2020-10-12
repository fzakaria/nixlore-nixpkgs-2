From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foot: 1.4.4 -> 1.5.1
Date: Mon, 12 Oct 2020 16:45:34 +0000
Message-ID: <100345.rc503415369@nixpkgs.nixlore.dev>
In-Reply-To: <100345.patch.445e34a2681c@nixpkgs.nixlore.dev>
References: <100345@nixpkgs.nixlore.dev> <100345.patch.445e34a2681c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100345#discussion_r503415369
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tllist/default.nix b/pkgs/development/libraries/tllist/default.nix
> @@ -2,12 +2,12 @@
> [...]
> +  version = "1.0.4";
>  
>    src = fetchgit {
>      url = "https://codeberg.org/dnkl/tllist.git";
>      rev = "${version}";
> -    sha256 = "095wly66z9n2r6h318rackgl4g1w9l1vj96367ngcw7rpva9yppl";
> +    sha256 = "sha256-+u8p/VmI61SGRhZHaJBwgcVNetNOrYzg2NVQehbfRqg=";
>    };

Also enable tests for `tllist`:

```suggestion
    doCheck = true;
    
```
