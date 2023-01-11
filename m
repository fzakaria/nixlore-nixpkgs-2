From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: 3.9.0 -> 3.9.2
Date: Wed, 11 Jan 2023 16:54:20 +0000
Message-ID: <210181.rc1067233474@nixpkgs.nixlore.dev>
In-Reply-To: <210181.patch.eb9c93b9bd7b@nixpkgs.nixlore.dev>
References: <210181@nixpkgs.nixlore.dev> <210181.patch.eb9c93b9bd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210181#discussion_r1067233474
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -103,7 +117,7 @@ buildPythonPackage rec {
>  
>    meta = with lib; {
>      description = "Adobe Font Development Kit for OpenType";

```suggestion
    changelog = "https://github.com/adobe-type-tools/afdko/blob/${version}/NEWS.md";
    description = "Adobe Font Development Kit for OpenType";
```
