From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasel: 1.13.6 -> 1.14.0
Date: Mon, 12 Apr 2021 00:12:34 +0000
Message-ID: <119192.rc611267060@nixpkgs.nixlore.dev>
In-Reply-To: <119192.patch.fd980c588a6c@nixpkgs.nixlore.dev>
References: <119192@nixpkgs.nixlore.dev> <119192.patch.fd980c588a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119192#discussion_r611267060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dasel/default.nix b/pkgs/applications/misc/dasel/default.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "1.14.0";
>  
>    src = fetchFromGitHub {
>      owner = "TomWright";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-PTi1blbMVsuftLrFIYNDI8ZFEwRxDA53Md9oZTv7nHs=";
> +    sha256 = "sha256-Rq80FYjgmHVhu16hSvuW5ZKTJxb4ltUqm1szxutYBbw=";

```suggestion
    sha256 = "1g4a001k86myfln0xlzy8w9krwamvfchnvywpr1p3x6iw95z46w8";
```
