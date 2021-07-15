From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sync: unstable-2015-10-24 -> unstable-2021-07-14
Date: Thu, 15 Jul 2021 21:41:02 +0000
Message-ID: <130306.rc670823798@nixpkgs.nixlore.dev>
In-Reply-To: <130306.patch.36d34533d5fa@nixpkgs.nixlore.dev>
References: <130306@nixpkgs.nixlore.dev> <130306.patch.36d34533d5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130306#discussion_r670823798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-sync/default.nix b/pkgs/applications/version-management/git-and-tools/git-sync/default.nix
> @@ -1,15 +1,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "simonthum";
>      repo = "git-sync";
> -    rev = "eb9adaf2b5fd65aac1e83d6544b9076aae6af5b7";
> -    sha256 = "01if8y93wa0mwbkzkzx2v1vqh47zlz4k1dysl6yh5rmppd1psknz";
> +    sha256 = "sha256-PuYREW5NBkYF1tlcLTbOI8570nvHn5ifN8OIInfNNxI=";
> +    rev = "7d3d34bf3ee2483fba00948f5b97f964b849a590";

```suggestion
    rev = "7d3d34bf3ee2483fba00948f5b97f964b849a590";
    sha256 = "sha256-PuYREW5NBkYF1tlcLTbOI8570nvHn5ifN8OIInfNNxI=";
```
