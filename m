From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: 2023.02.27.00 -> 2024.01.08.00
Date: Sun, 14 Jan 2024 21:06:48 +0000
Message-ID: <258942.rc1451803250@nixpkgs.nixlore.dev>
In-Reply-To: <258942.patch.f74803c3217b@nixpkgs.nixlore.dev>
References: <258942@nixpkgs.nixlore.dev> <258942.patch.f74803c3217b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258942#discussion_r1451803250
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
> @@ -22,13 +22,13 @@
> [...]
> +  version = "2024.01.08.00";
>  
>    src = fetchFromGitHub {
>      owner = "facebook";
>      repo = "folly";
>      rev = "v${version}";
> -    sha256 = "sha256-DfZiVxncpKSPn9BN25d8o0/tC27+HhSG/t53WgzAT/s=";
> +    sha256 = "sha256-s2havLUpmnYP6shCDtcqblGTqFq1nGsfHWd8b8A0t7Y=";

```suggestion
    hash = "sha256-s2havLUpmnYP6shCDtcqblGTqFq1nGsfHWd8b8A0t7Y=";
```
