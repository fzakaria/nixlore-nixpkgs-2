From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperscan: 5.4.0 -> 5.4.2
Date: Thu, 08 Jun 2023 07:49:15 +0000
Message-ID: <236604.rc1222594403@nixpkgs.nixlore.dev>
In-Reply-To: <236604.patch.9e6b04f76357@nixpkgs.nixlore.dev>
References: <236604@nixpkgs.nixlore.dev> <236604.patch.9e6b04f76357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236604#discussion_r1222594403
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyperscan/default.nix b/pkgs/development/libraries/hyperscan/default.nix
> @@ -11,23 +11,20 @@
> [...]
> -  version = "5.4.0";
> +  version = "5.4.2";
>  
>    src = fetchFromGitHub {
>      owner = "intel";
>      repo = pname;
> -    sha256 = "sha256-AJAjaXVnGqIlMk+gb6lpTLUdZr8nxn2XSW4fj6j/cmk=";
> +    sha256 = "sha256-tzmVc6kJPzkFQLUM1MttQRLpgs0uckbV6rCxEZwk1yk=";

```suggestion
    hash = "sha256-tzmVc6kJPzkFQLUM1MttQRLpgs0uckbV6rCxEZwk1yk=";
```
