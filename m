From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drat-trim: 2020-06-05 -> 2023-05-22
Date: Tue, 12 Sep 2023 08:22:49 +0000
Message-ID: <254490.rc1322639406@nixpkgs.nixlore.dev>
In-Reply-To: <254490.patch.8c55974f8920@nixpkgs.nixlore.dev>
References: <254490@nixpkgs.nixlore.dev> <254490.patch.8c55974f8920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254490#discussion_r1322639406
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/drat-trim/default.nix b/pkgs/applications/science/logic/drat-trim/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "drat-trim-unstable";
> -  version = "2020-06-05";
> +  version = "2023-05-22";

```suggestion
  version = "unstable-2023-05-22";
```
