From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 01 Oct 2023 10:15:50 +0000
Message-ID: <255688.rc1342112155@nixpkgs.nixlore.dev>
In-Reply-To: <255688.rc1342108943@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.rc1342108943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1342112155
X-GitHub-Login: eclairevoyant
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

that's not true. see #246386
