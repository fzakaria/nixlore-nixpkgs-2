From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] operator-sdk: 1.5.0 -> 1.10.0
Date: Mon, 09 Aug 2021 10:06:51 +0000
Message-ID: <133238.rc685066025@nixpkgs.nixlore.dev>
In-Reply-To: <133238.patch.25b3ef5ab7c7@nixpkgs.nixlore.dev>
References: <133238@nixpkgs.nixlore.dev> <133238.patch.25b3ef5ab7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133238#discussion_r685066025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/operator-sdk/default.nix b/pkgs/development/tools/operator-sdk/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-95fTfUKoknGBIoc/ALd5w9X89Tl9DBxapl9EgWENsa0=";
> +    sha256 = "sha256:1qvwk2gyawa3ihi5zqynrimxf426x22kplr3gdb91m9bx9dwqs3v";
>    };
>  
> -  vendorSha256 = "sha256-Sp0ml5tnsbnuyk3NkA80dmFj6IOiL/NeYYbEbr7EPRY=";
> +  vendorSha256 = "sha256:1chfiqxljpq6rad4fnqf3dcri63qr9vb765kphw98ly4s0mwm1aj";

```suggestion
  vendorSha256 = "1chfiqxljpq6rad4fnqf3dcri63qr9vb765kphw98ly4s0mwm1aj";
```
