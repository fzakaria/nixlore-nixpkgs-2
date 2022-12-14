From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Wed, 14 Dec 2022 17:00:09 +0000
Message-ID: <205351.rc1048730792@nixpkgs.nixlore.dev>
In-Reply-To: <205351.rc1047974522@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.rc1047974522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1048730792
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -32,3 +32,11 @@ mypkg = let
>    }});
>  in callPackage { inherit cudaPackages; };
>  ```
> +
> +cudaPackages also provides a default set of cudaCapabilites for cards based on the

Updated docs.
