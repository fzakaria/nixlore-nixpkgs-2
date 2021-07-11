From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cod: unstable-2020-09-10 -> 0.1.0
Date: Sun, 11 Jul 2021 19:59:48 +0000
Message-ID: <129951.rc667528717@nixpkgs.nixlore.dev>
In-Reply-To: <129951.patch.f638849080be@nixpkgs.nixlore.dev>
References: <129951@nixpkgs.nixlore.dev> <129951.patch.f638849080be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129951#discussion_r667528717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cod/default.nix b/pkgs/tools/misc/cod/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      repo = pname;
> -    rev = "ae68da08339471dd278d6df79abbfd6fe89a10fe";
> -    sha256 = "1l3gn9v8dcy72f5xq9hwbkvkis0vp4dp8qyinsrii3acmhksg9v6";
> +    rev = "v${version}";
> +    sha256 = "0wi680sxpv0kp1ggy21qp4c4ms79hw4z9w9kvp278p8z3y8wwglr";
>    };
>  
>    vendorSha256 = "1arllkiz1hk12hq5b2zpg3f8i9lxl66mil5sdv8gnhflmb37vbv3";

```suggestion
  vendorSha256 = "0ann1fbh8rqys3rwbz5h9mfnvkpqiw5rgkd4c30y99706h2dzv4i";
```
