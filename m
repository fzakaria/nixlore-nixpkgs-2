From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Tue, 30 Jun 2020 15:38:44 +0000
Message-ID: <91738.rc447781826@nixpkgs.nixlore.dev>
In-Reply-To: <91738.rc447729703@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.rc447729703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r447781826
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "Lightweight Discord client which uses GTK3 for the user interface";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ skykanin ];
> +    homepage = "https://github.com/diamondburned/gtkcord3";
> +    platforms = [ "x86_64-darwin" "x86_64-linux" ];

There are no such attributes in `platforms` instead I opted for `platforms.darwin ++ platforms.linux`
