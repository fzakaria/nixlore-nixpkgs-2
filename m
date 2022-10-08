From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.1.3 -> 3.2.1, add aarch64-darwin support
Date: Sat, 08 Oct 2022 16:20:38 +0000
Message-ID: <194937.rc990660206@nixpkgs.nixlore.dev>
In-Reply-To: <194937.patch.4836d085e453@nixpkgs.nixlore.dev>
References: <194937@nixpkgs.nixlore.dev> <194937.patch.4836d085e453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194937#discussion_r990660206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -66,31 +66,28 @@
> [...]
> +  wxGTK31.overrideAttrs (oldAttrs: rec {
> +    version = "3.1.3.1-${pname}";
> +    src = fetchFromGitHub {
> +      owner = pname;
> +      repo = "wxWidgets";
> +      rev = "v${version}";
> +      sha256 = "sha256-1gO86/uIoo97v2KzJ7iz/hou6Fji3RkL9fM23DWyg/w=";
> +      fetchSubmodules = true;

```suggestion
      fetchSubmodules = true;
      sha256 = "sha256-1gO86/uIoo97v2KzJ7iz/hou6Fji3RkL9fM23DWyg/w=";
```
