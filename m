From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-onedark-theme: init
Date: Sat, 28 Nov 2020 04:40:58 +0000
Message-ID: <89623.rc531859814@nixpkgs.nixlore.dev>
In-Reply-To: <89623.patch.51649fc89597@nixpkgs.nixlore.dev>
References: <89623@nixpkgs.nixlore.dev> <89623.patch.51649fc89597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89623#discussion_r531859814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -202,6 +202,18 @@ in rec {
>        sha256 = "10s0xdhmg0dhpj13ybcq72pw3xgb2dq5v5h2mwidzqyh9g17wndh";
>      };
>    };
> +  
> +  onedark-theme = mkDerivation {
> +    pluginName = "onedark-theme";
> +    version = "unstable-2020-06-07";
> +    src = pkgs.fetchFromGitHub {

```suggestion
    src = fetchFromGitHub {
```
