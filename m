From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdk-aac: fix the license
Date: Mon, 25 Sep 2023 21:25:49 +0000
Message-ID: <257338.rc1336404188@nixpkgs.nixlore.dev>
In-Reply-To: <257338.patch.5d5c872bdffb@nixpkgs.nixlore.dev>
References: <257338@nixpkgs.nixlore.dev> <257338.patch.5d5c872bdffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257338#discussion_r1336404188
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -481,6 +481,10 @@ in mkLicense lset) ({
>      free = false;
>    };
>  
> +  fraunhofer-fdk = {
> +    fullName = "Software License for The Fraunhofer FDK AAC Codec Library";

Looks great!

I think you can add a known `spdxId`, and probably use full name from there as well:: https://spdx.org/licenses/FDK-AAC.html . Maybe something like:

```nix
spdxId = "FDK-AAC";
fullName = "Fraunhofer FDK AAC Codec Library";
```
