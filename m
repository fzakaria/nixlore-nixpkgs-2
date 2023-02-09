From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperview: init at unstable-2020-09-22
Date: Thu, 09 Feb 2023 20:51:38 +0000
Message-ID: <209624.rc1102011225@nixpkgs.nixlore.dev>
In-Reply-To: <209624.patch.0614908d6268@nixpkgs.nixlore.dev>
References: <209624@nixpkgs.nixlore.dev> <209624.patch.0614908d6268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209624#discussion_r1102011225
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/paperview/default.nix b/pkgs/tools/X11/paperview/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "paperview";
> +  version = "40162fb76566fec8163c338c169c2fcd9df6ef42"; # project dont have any releases/tags
> +
> +  src = fetchFromGitHub {
> +    owner = "glouw";
> +    repo = "paperview";
> +    rev = version;
> +    sha256 = "sha256-rvf89vMIT274+Hva+N4KFu1iT2XE6fq5Bi4kOQg2M0g=";

```suggestion
    hash = "sha256-rvf89vMIT274+Hva+N4KFu1iT2XE6fq5Bi4kOQg2M0g=";
```
