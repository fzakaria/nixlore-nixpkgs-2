From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OctoPrint-plugins: M84MotorsOff, CostEstimation, DisplayProgress, Telegram
Date: Tue, 16 Mar 2021 12:16:05 +0000
Message-ID: <116474.rc595113152@nixpkgs.nixlore.dev>
In-Reply-To: <116474.rc594718398@nixpkgs.nixlore.dev>
References: <116474@nixpkgs.nixlore.dev> <116474.rc594718398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116474#discussion_r595113152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -71,6 +109,25 @@ in {
> [...]
> +      rev = version;
> +      sha256 = "080prvfwggl4vkzyi369vxh1n8231hrl8a44f399laqah3dn5qw4";
> +    };
> +
> +    meta = with stdenv.lib; {
> +      description = "Displays the job progress on the printer's display";
> +      homepage = "https://github.com/OctoPrint/OctoPrint-DisplayProgress";
> +      license = licenses.agpl3;

```suggestion
      license = licenses.agpl3Only;
```
