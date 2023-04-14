From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenses: add CC-BY-NC-ND-4.0
Date: Fri, 14 Apr 2023 17:56:44 +0000
Message-ID: <226128.rc1167139213@nixpkgs.nixlore.dev>
In-Reply-To: <226128.rc1167107008@nixpkgs.nixlore.dev>
References: <226128@nixpkgs.nixlore.dev> <226128.rc1167107008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226128#discussion_r1167139213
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

About the snippet and the commit: I am working on a personal project, packaging Herb Sutter's [cppfront project](https://github.com/hsutter/cppfront/) which is licensed as CC-BY-NC-ND-4.0. `cppfront` is nowhere near production ready to be included in Nixpkgs.

My current package [just write the license directly in-derivation](https://github.com/COLAMAroro/nixos-packages/blob/main/custom-packages/cppfront/default.nix#L7), but it would make it prettier if it was relying on a nixpkgs license, and that's something less for the next contributor trying to add a CC-BY-NC-ND-4.0 package :)
