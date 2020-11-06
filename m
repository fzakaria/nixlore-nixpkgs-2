From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint: add marlingcodedocumentation
Date: Fri, 06 Nov 2020 14:16:34 +0000
Message-ID: <103004.rc518778626@nixpkgs.nixlore.dev>
In-Reply-To: <103004.patch.1122d28e9f81@nixpkgs.nixlore.dev>
References: <103004@nixpkgs.nixlore.dev> <103004.patch.1122d28e9f81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103004#discussion_r518778626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -109,6 +109,25 @@ in {
> [...]
>  
> +  marlingcodedocumentation = buildPlugin rec {
> +    pname = "MarlinGcodeDocumentation";
> +    version = "0.11.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "costas-basdekis";
> +      repo = "${pname}";

```suggestion
      repo = pname;
```
