From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashdeep: fix darwin build
Date: Fri, 02 Sep 2022 03:51:59 +0000
Message-ID: <189235.rc961265429@nixpkgs.nixlore.dev>
In-Reply-To: <189235.patch.e814cd5ae82b@nixpkgs.nixlore.dev>
References: <189235@nixpkgs.nixlore.dev> <189235.patch.e814cd5ae82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189235#discussion_r961265429
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashdeep/default.nix b/pkgs/tools/security/hashdeep/default.nix
> @@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/jessek/hashdeep/commit/6ef69a26126ee4e69a25392fd456b8a66c51dffd.patch";
>        sha256 = "sha256-IrqcnrKINeoh56FR25FzSM1YJMkM2yFd/GwOeWGRLFo=";
>      })
> +    (fetchpatch {
> +      # fix the spacing between the string literals and macros

nitpick
```suggestion
      # Fix the spacing between the string literals and macros, see https://github.com/jessek/hashdeep/pull/385
```
