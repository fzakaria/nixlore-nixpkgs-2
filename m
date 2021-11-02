From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapmaker-luban: init at 4.0.3
Date: Tue, 02 Nov 2021 20:25:07 +0000
Message-ID: <144156.rc741437047@nixpkgs.nixlore.dev>
In-Reply-To: <144156.patch.74551fd199c4@nixpkgs.nixlore.dev>
References: <144156@nixpkgs.nixlore.dev> <144156.patch.74551fd199c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144156#discussion_r741437047
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snapmaker-luban/default.nix b/pkgs/applications/misc/snapmaker-luban/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    icon = "snapmaker-luban";
> +    inherit desktopName;
> +    genericName = meta.description;
> +    categories = "Office;Printing;";
> +  };
> +
> +  meta = with lib; {
> +    description = "Snapmaker Luban is an easy-to-use 3-in-1 software tailor-made for Snapmaker machines.";

Please remove the trailing `.`

Other than that the nix generally looks good

I guess you could also add `runHook preInstall` and `runHook postInstall` to the top and bottom of the `installPhase` respectively
