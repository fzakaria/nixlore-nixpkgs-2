From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mac-fdisk & pdisk: init
Date: Wed, 12 Oct 2022 18:54:16 +0000
Message-ID: <193551.rc993798188@nixpkgs.nixlore.dev>
In-Reply-To: <193551.patch.28726fadc08f@nixpkgs.nixlore.dev>
References: <193551@nixpkgs.nixlore.dev> <193551.patch.28726fadc08f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193551#discussion_r993798188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pdisk/default.nix b/pkgs/tools/system/pdisk/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    license = with licenses; [
> +      hpnd # original license statements seems to match this
> +      {
> +        # new files
> +        spdxId = "APSL-1.0";
> +        fullName = "Apple Public Source License 1.0";
> +        url = "https://web.archive.org/web/20040701000000*/http://www.opensource.apple.com/apsl/1.0.txt";
> +      }

Lets move this to lib.licenses
