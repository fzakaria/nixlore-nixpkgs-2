From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Sat, 13 Nov 2021 18:23:14 +0000
Message-ID: <145778.rc748750809@nixpkgs.nixlore.dev>
In-Reply-To: <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r748750809
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,94 @@
> [...]
> +  version = "1276-4.0b1";
>  
>    src = fetchFromGitHub {
>      owner = "processing";
> -    repo = "processing";
> -    rev = "processing-0270-${version}";
> -    sha256 = "0cvv8jda9y8qnfcsziasyv3w7h3w22q78ihr23cm4an63ghxci58";
> +    repo = "${pname}";

```suggestion
    repo = "processing4";
```
