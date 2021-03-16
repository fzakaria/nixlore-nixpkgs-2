From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OctoPrint-plugins: M84MotorsOff, CostEstimation, DisplayProgress, Telegram
Date: Tue, 16 Mar 2021 12:15:45 +0000
Message-ID: <116474.rc595112933@nixpkgs.nixlore.dev>
In-Reply-To: <116474.rc594717960@nixpkgs.nixlore.dev>
References: <116474@nixpkgs.nixlore.dev> <116474.rc594717960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116474#discussion_r595112933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -13,6 +13,25 @@ self: super: let
> [...]
> +      rev = "v${version}";
> +      sha256 = "1w6h4hia286lbz2gy33rslq02iypx067yqn413xcipb07ivhvdq7";
> +    };
> +
> +    meta = with stdenv.lib; {
> +      description = ''Changes the "Motors off" button in octoprint's control tab to issue an M84 command to allow compatibility with Repetier firmware Resources'';
> +      homepage = "https://github.com/ntoff/OctoPrint-M84MotOff";
> +      license = licenses.agpl3;

```suggestion
      license = licenses.agpl3Only;
```
