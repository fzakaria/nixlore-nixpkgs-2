From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenses: add CC-BY-NC-ND-4.0
Date: Fri, 14 Apr 2023 17:22:03 +0000
Message-ID: <226128.rc1167107008@nixpkgs.nixlore.dev>
In-Reply-To: <226128.patch.4d40cb6a965c@nixpkgs.nixlore.dev>
References: <226128@nixpkgs.nixlore.dev> <226128.patch.4d40cb6a965c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226128#discussion_r1167107008
X-GitHub-Login: apfelkuchen6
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

```suggestion
    spdxId = "CC-BY-NC-ND-4.0";
    fullName = "Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International";
```

If you want to add software using this license, you can just include this commit in the PR that adds the software (but order it before the commit that uses the license).
