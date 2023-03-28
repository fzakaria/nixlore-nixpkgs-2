From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dontgo403: 0.5 -> 0.8.1
Date: Tue, 28 Mar 2023 21:59:07 +0000
Message-ID: <223496.rc1151191013@nixpkgs.nixlore.dev>
In-Reply-To: <223496.patch.9b7eb1679d29@nixpkgs.nixlore.dev>
References: <223496@nixpkgs.nixlore.dev> <223496.patch.9b7eb1679d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223496#discussion_r1151191013
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dontgo403/default.nix b/pkgs/tools/security/dontgo403/default.nix
> @@ -5,20 +5,21 @@
> [...]
>  
> -  vendorSha256 = "sha256-jF+CSmLHMdlFpttYf3pK84wdfFAHSVPAK8S5zunUzB0=";
> +  vendorHash = "sha256-he/+M8NffvMLTdFQy5E2EnqLXkS/tK6eUGXTBKZSZCw=";
>  
>    meta = with lib; {
>      description = "Tool to bypass 40X response codes";
>      homepage = "https://github.com/devploit/dontgo403";
> +    chnagelog = "https://github.com/devploit/dontgo403/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/devploit/dontgo403/releases/tag/${version}";
```
