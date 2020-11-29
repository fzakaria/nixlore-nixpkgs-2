From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Sun, 29 Nov 2020 02:14:10 +0000
Message-ID: <91738.rc532131452@nixpkgs.nixlore.dev>
In-Reply-To: <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r532131452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  subPackages = [ "." ];
> +  
> +  meta = with lib; {
> +    description = "Lightweight Discord client which uses GTK3 for the user interface";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ skykanin ];
> +    homepage = "https://github.com/diamondburned/gtkcord3";
> +    platforms = platforms.darwin ++ platforms.linux;

```suggestion
```
set by goBuildModule.
