From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OctoPrint-plugins: M84MotorsOff, CostEstimation, DisplayProgress, Telegram
Date: Mon, 15 Mar 2021 22:12:07 +0000
Message-ID: <116474.rc594718585@nixpkgs.nixlore.dev>
In-Reply-To: <116474.patch.7e35bf23c28c@nixpkgs.nixlore.dev>
References: <116474@nixpkgs.nixlore.dev> <116474.patch.7e35bf23c28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116474#discussion_r594718585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -240,6 +297,27 @@ in {
> [...]
> +      rev = version;
> +      sha256 = "14d9f9a5m1prcikd7y26qks6c2ls6qq4b97amn24q5a8k5hbgl94";
> +    };
> +
> +    propagatedBuildInputs = with super; [ pillow ];
> +
> +    meta = with stdenv.lib; {
> +      description = ''Plugin for octoprint to send status messages and receive commands via Telegram messenger.'';

```suggestion
      description = "Plugin to send status messages and receive commands via Telegram messenger";
```
