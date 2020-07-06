From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Mon, 06 Jul 2020 06:57:42 +0000
Message-ID: <91738.rc450019102@nixpkgs.nixlore.dev>
In-Reply-To: <91738.rc447288872@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.rc447288872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r450019102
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

Oh, `platforms.x86_64` does actually exist. Sorry about that. Though it is usually better to just use `platforms.unix` since `aarch64` is on the rise.
