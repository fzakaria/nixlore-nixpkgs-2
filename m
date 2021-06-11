From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] whitesur-icon-theme: init at 2021-05-20
Date: Fri, 11 Jun 2021 12:37:22 +0000
Message-ID: <126491.rc649942558@nixpkgs.nixlore.dev>
In-Reply-To: <126491.rc649434427@nixpkgs.nixlore.dev>
References: <126491@nixpkgs.nixlore.dev> <126491.rc649434427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126491#discussion_r649942558
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      gtk-update-icon-cache $theme
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "MacOS Big Sur style icon theme for Linux desktops";
> +    homepage = "https://github.com/vinceliuice/WhiteSur-icon-theme";
> +    license = licenses.gpl3;

Wrote that in the matrix chat, forgot to update here. 
Appreciate it!
