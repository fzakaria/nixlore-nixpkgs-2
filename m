From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deltachat-desktop: init at unstable-2021-08-04
Date: Wed, 04 Aug 2021 13:07:48 +0000
Message-ID: <130561.rc682598028@nixpkgs.nixlore.dev>
In-Reply-To: <130561.patch.8959f1d2e822@nixpkgs.nixlore.dev>
References: <130561@nixpkgs.nixlore.dev> <130561.patch.8959f1d2e822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130561#discussion_r682598028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +nodePackages.deltachat-desktop.override rec {
> +  pname = "deltachat-desktop";
> +  version = "1.20.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "deltachat";
> +    repo = "deltachat-desktop";
> +    rev = "dd9cb60965b37c07cb45ec3579efd75dd7a1b571";

```suggestion
    rev = "v{version}";
```
