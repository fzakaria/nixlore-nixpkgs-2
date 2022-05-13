From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: add patch for octave incorrectly failing on package builds
Date: Fri, 13 May 2022 16:05:43 +0000
Message-ID: <172886.rc872563491@nixpkgs.nixlore.dev>
In-Reply-To: <172886.patch.8399907be3c0@nixpkgs.nixlore.dev>
References: <172886@nixpkgs.nixlore.dev> <172886.patch.8399907be3c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172886#discussion_r872563491
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -119,6 +119,10 @@ let
>        sha256 = "sha256-1KnYHz9ntKbgfLeoDcsQrV6RdvzDB2LHCoFYCmS4sLY=";
>      };
>  
> +    patches = [
> +      ./patches/bug62436.patch

```suggestion
      # https://savannah.gnu.org/support/download.php?file_id=53190
      ./patches/bug62436.patch
```
