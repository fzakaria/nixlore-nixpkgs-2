From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.7.0 -> 0.8.0
Date: Tue, 08 Jun 2021 15:22:40 +0000
Message-ID: <126059.rc647550160@nixpkgs.nixlore.dev>
In-Reply-To: <126059.patch.9012ed2a80c8@nixpkgs.nixlore.dev>
References: <126059@nixpkgs.nixlore.dev> <126059.patch.9012ed2a80c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126059#discussion_r647550160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gup/default.nix b/pkgs/development/tools/build-managers/gup/default.nix
> @@ -1,12 +1,12 @@
> [...]
> -  version = "0.7.0";
> +  version = "0.8.0";
>    src = fetchFromGitHub {
>      owner = "timbertson";
>      repo = "gup";
> -    rev = "version-0.7.0";
> -    sha256 = "1pwnmlq2pgkkln9sgz4wlb9dqlqw83bkf105qljnlvggc21zm3pv";
> +    rev = "version-0.8.0";

```suggestion
    rev = "version-${version}";
```
