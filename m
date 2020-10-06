From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dracula-theme: 1.3.0 -> 2.0 and rename ant-dracula to dracula-theme
Date: Tue, 06 Oct 2020 08:11:44 +0000
Message-ID: <99704.rc500085956@nixpkgs.nixlore.dev>
In-Reply-To: <99704.patch.0f1be681168c@nixpkgs.nixlore.dev>
References: <99704@nixpkgs.nixlore.dev> <99704.patch.0f1be681168c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99704#discussion_r500085956
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -738,4 +738,7 @@ mapAliases ({
>    /* Cleanup before 21.03 */
>    riot-desktop = throw "riot-desktop is now element-desktop!";
>    riot-web = throw "riot-web is now element-web";
> +
> +  ant-dracula-theme = throw "ant-dracula-theme is now dracula-theme";

Can this mention that the theme name has changed. For example I will have to change my config [here](https://github.com/alexarice/dotfiles/blob/f10a92b45730adf87b1f39e7c891ab25cfe15fc8/dotfiles/gtk.nix#L13)
