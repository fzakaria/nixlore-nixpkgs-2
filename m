From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chamber: 2.8.2 -> 2.9.0
Date: Mon, 28 Dec 2020 12:05:07 +0000
Message-ID: <107760.rc549324087@nixpkgs.nixlore.dev>
In-Reply-To: <107760.patch.113c1ce19a7e@nixpkgs.nixlore.dev>
References: <107760@nixpkgs.nixlore.dev> <107760.patch.113c1ce19a7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107760#discussion_r549324087
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/chamber/default.nix b/pkgs/tools/admin/chamber/default.nix
> @@ -1,15 +1,23 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-7L9RaE4LvHRR6MUimze5QpbnfasWJdY4arfS/Usy2q0=";
> +    sha256 = "eOMY9P/fCYvnl6KGNb6wohykLA0Sj9Ti0L18gx5dqUk=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/segmentio/chamber/pull/290.patch";

please use the commit patch
```suggestion
      url = "https://github.com/segmentio/chamber/commit/3aeb416cdf4c232552b653262e37047fc13b1f02.patch";
```
