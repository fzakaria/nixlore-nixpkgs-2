From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Mon, 29 Jun 2020 22:17:58 +0000
Message-ID: <91738.rc447288872@nixpkgs.nixlore.dev>
In-Reply-To: <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r447288872
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "A lightweight Discord client which uses GTK3 for the user interface.";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ skykanin ];
> +    homepage = "https://github.com/diamondburned/gtkcord3";
> +    platforms = platforms.x86_64;

This does not look correct. Missing Linux or Darwin qualifier.
