From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OctoPrint-plugins: M84MotorsOff, CostEstimation, DisplayProgress, Telegram
Date: Mon, 15 Mar 2021 22:11:24 +0000
Message-ID: <116474.rc594718221@nixpkgs.nixlore.dev>
In-Reply-To: <116474.patch.7e35bf23c28c@nixpkgs.nixlore.dev>
References: <116474@nixpkgs.nixlore.dev> <116474.patch.7e35bf23c28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116474#discussion_r594718221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -52,6 +71,25 @@ in {
> [...]
> +      owner = "OllisGit";
> +      repo = "OctoPrint-${pname}";
> +      rev = version;
> +      sha256 = "1j476jcw7gh8zqqdc5vddwv5wpjns7cd1hhpn7m9fxq3d5bi077w";
> +    };
> +
> +    meta = with stdenv.lib; {
> +      description = ''OctoPrint plugin to display the estimated print cost for the loaded model.'';

```suggestion
      description = "Plugin to display the estimated print cost for the loaded model";
```
