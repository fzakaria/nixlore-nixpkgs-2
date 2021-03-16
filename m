From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OctoPrint-plugins: M84MotorsOff, CostEstimation, DisplayProgress, Telegram
Date: Tue, 16 Mar 2021 12:16:12 +0000
Message-ID: <116474.rc595113224@nixpkgs.nixlore.dev>
In-Reply-To: <116474.rc594718654@nixpkgs.nixlore.dev>
References: <116474@nixpkgs.nixlore.dev> <116474.rc594718654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116474#discussion_r595113224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -240,6 +297,27 @@ in {
> [...]
> +    };
> +
> +    propagatedBuildInputs = with super; [ pillow ];
> +
> +    meta = with stdenv.lib; {
> +      description = ''Plugin for octoprint to send status messages and receive commands via Telegram messenger.'';
> +      homepage = "https://github.com/fabianonline/OctoPrint-Telegram";
> +      license = licenses.agpl3;

```suggestion
      license = licenses.agpl3Only;
```
