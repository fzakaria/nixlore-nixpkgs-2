From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manga-cli: init at 1.0.5
Date: Sat, 27 Aug 2022 13:27:00 +0000
Message-ID: <188444.rc956582273@nixpkgs.nixlore.dev>
In-Reply-To: <188444.rc956582028@nixpkgs.nixlore.dev>
References: <188444@nixpkgs.nixlore.dev> <188444.rc956582028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188444#discussion_r956582273
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/manga-cli/default.nix b/pkgs/tools/misc/manga-cli/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, bash
> +, img2pdf
> +, zathura
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "manga-cli";
> +
> +  version = "1.0.5";

Also, I think it would be better to call this version `unstable-YYYY-MM-DD` because the upstream doesn't set release tags. I understand that the version is [specified](https://github.com/7USTIN/manga-cli/blob/a69fe935341eaf96618a6b2064d4dcb36c8690b5/manga-cli#L3) in the script, but still. Maybe you can open an issue and ask the developer to set tags.
