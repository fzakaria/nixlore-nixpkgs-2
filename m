From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 01 Oct 2023 09:49:17 +0000
Message-ID: <255688.rc1342108943@nixpkgs.nixlore.dev>
In-Reply-To: <255688.patch.70f36277f975@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.patch.70f36277f975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1342108943
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yunfaavatar/package.nix b/pkgs/by-name/yu/yunfaavatar/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Utility for automatic centralized changing of avatar in Github, Discord, Steam, Hypixel, and many more";
> +    homepage = "https://github.com/yunfachi/yunfaAvatar";
> +    license = licenses.unfree;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [yunfachi];
> +    mainProgram = "yunfaavatar";

This doesn't need to be set if it matches the package name.
