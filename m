From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mg: 6.8.1 -> 6.9
Date: Sat, 12 Jun 2021 19:41:41 +0000
Message-ID: <126694.rc650428764@nixpkgs.nixlore.dev>
In-Reply-To: <126694.patch.45943327d1a8@nixpkgs.nixlore.dev>
References: <126694@nixpkgs.nixlore.dev> <126694.patch.45943327d1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126694#discussion_r650428764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mg/default.nix b/pkgs/applications/editors/mg/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "6.9";
>  
>    src = fetchFromGitHub {
>      owner = "ibara";
>      repo = "mg";
> -    rev = "mg-6.8.1";
> -    sha256 = "0fyqyi5sag13jx8bc22bvkgybddvsr0wdili9ikxnpnqg2w84fx7";
> +    rev = "mg-6.9";

```suggestion
    rev = "mg-${version}";
```
