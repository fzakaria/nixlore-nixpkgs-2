From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] python3Packages.google-cloud-*: updates
Date: Tue, 08 Jun 2021 14:42:05 +0000
Message-ID: <126015.rc647511444@nixpkgs.nixlore.dev>
In-Reply-To: <126015.r678614305@nixpkgs.nixlore.dev>
References: <126015@nixpkgs.nixlore.dev> <126015.r678614305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126015#discussion_r647511444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-inspect/default.nix b/pkgs/development/python-modules/typing-inspect/default.nix
> @@ -16,16 +18,26 @@ buildPythonPackage rec {
>      sha256 = "1dzs9a1pr23dhbvmnvms2jv7l7jk26023g5ysf0zvnq8b791s6wg";
>    };
>  
> +  patches = lib.optional (pythonAtLeast "3.9") [

```suggestion
  patches = [
```
