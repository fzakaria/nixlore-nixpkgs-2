From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.blinkstick: blinkstick: 1.2.0 -> unstable-2023-05-04
Date: Sun, 13 Aug 2023 16:49:08 +0000
Message-ID: <246177.rc1292824262@nixpkgs.nixlore.dev>
In-Reply-To: <246177.patch.ff16588aa6a5@nixpkgs.nixlore.dev>
References: <246177@nixpkgs.nixlore.dev> <246177.patch.ff16588aa6a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246177#discussion_r1292824262
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blinkstick/default.nix b/pkgs/development/python-modules/blinkstick/default.nix
> @@ -1,35 +1,25 @@
> [...]
> -
>    propagatedBuildInputs = [ pyusb ];
>  
> -  # Project has no tests
>    doCheck = false;
>    pythonImportsCheck = [ "blinkstick" ];
>  
>    meta = with lib; {

Since you've gone ahead and explicitly prefixed everything with `lib.`:

```suggestion
  meta = {
```
