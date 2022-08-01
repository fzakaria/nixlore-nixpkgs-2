From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quickder: 1.3.0 -> 1.7.1
Date: Mon, 01 Aug 2022 21:12:39 +0000
Message-ID: <184588.rc934924131@nixpkgs.nixlore.dev>
In-Reply-To: <184588.patch.ce9f1f38b1bb@nixpkgs.nixlore.dev>
References: <184588@nixpkgs.nixlore.dev> <184588.patch.ce9f1f38b1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184588#discussion_r934924131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickder/default.nix b/pkgs/development/libraries/quickder/default.nix
> @@ -1,50 +1,58 @@
> [...]
> -    sha256 = "15lxv8vcjnsjxg7ywcac5p6mj5vf5pxq1219yap653ci4f1liqfr";
> -    rev = "version-${version}";
> -    owner = "vanrein";
> +  src = fetchFromGitLab {
> +    sha256 = "sha256-f+ph5PL+uWRkswpOLDwZFWjh938wxoJ6xocJZ2WZLEk=";
> +    rev = "v${version}";
> +    owner = "arpa2";
>      repo = "quick-der";

```suggestion
    owner = "arpa2";
    repo = "quick-der";
    rev = "v${version}";
    sha256 = "sha256-f+ph5PL+uWRkswpOLDwZFWjh938wxoJ6xocJZ2WZLEk=";
```
