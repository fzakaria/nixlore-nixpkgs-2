From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morewaita-icon-theme: init at 42.3
Date: Thu, 02 Feb 2023 09:47:15 +0000
Message-ID: <214057.rc1094272842@nixpkgs.nixlore.dev>
In-Reply-To: <214057@nixpkgs.nixlore.dev>
References: <214057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214057#discussion_r1094272842
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/morewaita-icon-theme/default.nix b/pkgs/data/icons/morewaita-icon-theme/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An Adwaita style extra icons theme for Gnome Shell.";
> +    homepage = "https://github.com/somepaulo/MoreWaita";
> +    license = with licenses; [gpl3];
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [pkosel];

```suggestion
    maintainers = with maintainers; [ pkosel ];
```
