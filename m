From: "Baitinq" <Baitinq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manga-cli: init at 1.0.5
Date: Sat, 27 Aug 2022 16:43:07 +0000
Message-ID: <188444.rc956601414@nixpkgs.nixlore.dev>
In-Reply-To: <188444.rc956599632@nixpkgs.nixlore.dev>
References: <188444@nixpkgs.nixlore.dev> <188444.rc956599632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188444#discussion_r956601414
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/manga-cli/default.nix b/pkgs/tools/misc/manga-cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, img2pdf
> +, zathura
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "manga-cli";
> +
> +  version = "unstable-2022-04-11";

@Mic92 All done:)
