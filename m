From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Mon, 29 Jun 2020 22:17:14 +0000
Message-ID: <91738.rc447288218@nixpkgs.nixlore.dev>
In-Reply-To: <91738.rc446711688@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.rc446711688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r447288218
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +	'';
> +
> +  vendorSha256 = "0kzq8x0qcjr443ydj05s2f8ybszc2jzqa2annadp3hry8x2va2in";
> +
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "A lightweight Discord client which uses GTK3 for the user interface.";

Correct. Initial “A” can also be omitted.
