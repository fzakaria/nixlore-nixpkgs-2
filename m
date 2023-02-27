From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hub: unstable-2022-04-04 -> unstable-2022-12-01
Date: Mon, 27 Feb 2023 17:00:42 +0000
Message-ID: <217636.rc1119029428@nixpkgs.nixlore.dev>
In-Reply-To: <217636.patch.36fbc69d4143@nixpkgs.nixlore.dev>
References: <217636@nixpkgs.nixlore.dev> <217636.patch.36fbc69d4143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217636#discussion_r1119029428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/hub/default.nix b/pkgs/applications/version-management/hub/default.nix
> @@ -12,20 +12,33 @@
> [...]
> +    # Fix `fish` completions
> +    (fetchpatch {
> +      url = "https://github.com/github/hub/pull/3036.patch";
> +      hash = "sha256-pR/OkGa2ICR4n1pLNx8E2UTtLeDwFtXxeeTB94KFjC4=";
> +    })
> +    # Fix `bash` completions
> +    (fetchpatch {
> +      url = "https://github.com/github/hub/pull/2948.patch";

```suggestion
      url = "https://github.com/github/hub/pull/2948/commits/9233de7be31b1d8c796b5339d13932b892ede374.patch";
```
