From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenses: add CC-BY-NC-ND-4.0
Date: Fri, 14 Apr 2023 17:49:09 +0000
Message-ID: <226128.rc1167130140@nixpkgs.nixlore.dev>
In-Reply-To: <226128.rc1167107008@nixpkgs.nixlore.dev>
References: <226128@nixpkgs.nixlore.dev> <226128.rc1167107008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226128#discussion_r1167130140
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -230,6 +230,13 @@ in mkLicense lset) ({
>      free = false;
>    };
>  
> +  cc-by-nc-nd-40 = {
> +    spdxIt = "CC-BY-NC-ND-4.0";
> +    fullName = "Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International";
> +    url = "https://spdx.org/licenses/CC-BY-NC-ND-4.0.html";

About the URL: Without specifying it manually, there is no `url` attribute.
![image](https://user-images.githubusercontent.com/12484955/232119581-30ee2155-84ce-4596-92f0-2706ec4bf256.png)

The CC-BY-NC-ND-3.0 is indeed auto-generated, but not for 4.0
