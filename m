From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: 1.6 -> 2022-05-26
Date: Tue, 21 Feb 2023 15:56:44 +0000
Message-ID: <217345.rc1113261966@nixpkgs.nixlore.dev>
In-Reply-To: <217345.patch.9b63cf4b6ed9@nixpkgs.nixlore.dev>
References: <217345@nixpkgs.nixlore.dev> <217345.patch.9b63cf4b6ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217345#discussion_r1113261966
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -8,12 +8,12 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "jq";
> -  version = "1.6";
> +  version = "2022-05-26";

```suggestion
  version = "unstable-2022-05-26";
```

Since this isn't a release, we should prefix with `unstable-` to prevent version sorting from thinking the date is an actual version.
