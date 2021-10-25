From: "Diffumist" <Diffumist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nali: init at 0.3.1
Date: Mon, 25 Oct 2021 08:37:42 +0000
Message-ID: <142832.rc735377908@nixpkgs.nixlore.dev>
In-Reply-To: <142832.rc735372645@nixpkgs.nixlore.dev>
References: <142832@nixpkgs.nixlore.dev> <142832.rc735372645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142832#discussion_r735377908
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nali-go/default.nix b/pkgs/tools/networking/nali-go/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  subPackages = [ "." ];
> +  runVend = true;
> +
> +  meta = with lib; {
> +    description = "An offline tool for querying IP geographic information and CDN provider.";
> +    homepage = "https://github.com/zu1k/nali";
> +    license = licenses.mit;
> +    platforms = with platforms; linux ++ darwin;

Changes performed.
