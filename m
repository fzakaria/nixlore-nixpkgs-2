From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm-mobile-greeter: init at 2022-10-30
Date: Fri, 04 Nov 2022 08:57:22 +0000
Message-ID: <199154.rc1013764156@nixpkgs.nixlore.dev>
In-Reply-To: <199154.patch.32b67fe06229@nixpkgs.nixlore.dev>
References: <199154@nixpkgs.nixlore.dev> <199154.patch.32b67fe06229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199154#discussion_r1013764156
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-mobile-greeter/default.nix b/pkgs/applications/display-managers/lightdm-mobile-greeter/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  passthru.xgreeters = linkFarm "lightdm-mobile-greeter-xgreeters" [{
> +    path = "${lightdm-mobile-greeter}/share/applications/lightdm-mobile-greeter.desktop";
> +    name = "lightdm-mobile-greeter.desktop";
> +  }];
> +
> +  meta = with lib; {
> +    description = "A simple log in screen for use on touch screens.";

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes suggest that we can remove the trailing period

```suggestion
    description = "A simple log in screen for use on touch screens";
```
