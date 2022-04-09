From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaru-theme: 22.04.3.1 -> unstable-2022-04-07
Date: Sat, 09 Apr 2022 12:13:45 +0000
Message-ID: <167693.rc846624480@nixpkgs.nixlore.dev>
In-Reply-To: <167693.patch.510dfffd7567@nixpkgs.nixlore.dev>
References: <167693@nixpkgs.nixlore.dev> <167693.patch.510dfffd7567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167693#discussion_r846624480
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/yaru/default.nix b/pkgs/data/themes/yaru/default.nix
> @@ -16,21 +16,18 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "ubuntu";
>      repo = "yaru";
> -    rev = version;
> -    sha256 = "sha256-nNI6Nm3ZpIJRTbIbe/P9cKofcthb6qWKjn81/ZpPo2g=";
> +    rev = "71d8178c179476314543335a5b4bd878489cea6c";
> +    hash = "sha256-nrKZtNR9aFcmA/ZMpeCpdm5e+j44rLTgQKcjWSxkT0U=";

```suggestion
    rev = "9bdbf66bf3718c6595c7a15ef4698ba471a36526";
    sha256 = "02f6m0jxnsczw3y7v7bqdihxa33sx2z93yn3j8w4z9r9fv2pn06b";
```
