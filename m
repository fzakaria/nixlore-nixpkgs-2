From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OctoPrint-plugins: M84MotorsOff, CostEstimation, DisplayProgress, Telegram
Date: Mon, 15 Mar 2021 22:10:41 +0000
Message-ID: <116474.rc594717889@nixpkgs.nixlore.dev>
In-Reply-To: <116474.patch.7e35bf23c28c@nixpkgs.nixlore.dev>
References: <116474@nixpkgs.nixlore.dev> <116474.patch.7e35bf23c28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116474#discussion_r594717889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -13,6 +13,25 @@ self: super: let
> [...]
> +    src = fetchFromGitHub {
> +      owner = "ntoff";
> +      repo = "Octoprint-M84MotOff";
> +      rev = "v${version}";
> +      sha256 = "1w6h4hia286lbz2gy33rslq02iypx067yqn413xcipb07ivhvdq7";
> +    };
> +
> +    meta = with stdenv.lib; {

```suggestion
    meta = with lib; {
```
