From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Sun, 28 Jun 2020 23:25:45 +0000
Message-ID: <91738.rc446711688@nixpkgs.nixlore.dev>
In-Reply-To: <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r446711688
X-GitHub-Login: iblech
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

I believe that usually we don't include the trailing period `.` in descriptions.

Other than that, this pull request looks good to me! I don't have a Discord account, but I confirm that gtkcord builds and starts. Thank you for packaging gtkcord. :-)
