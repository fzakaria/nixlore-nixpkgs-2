From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciiidoctor-web-pdf: init at 1.0.0-alpha.14
Date: Sun, 24 Oct 2021 20:27:21 +0000
Message-ID: <142727.rc735166169@nixpkgs.nixlore.dev>
In-Reply-To: <142727.rc735137824@nixpkgs.nixlore.dev>
References: <142727@nixpkgs.nixlore.dev> <142727.rc735137824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142727#discussion_r735166169
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3642,6 +3642,10 @@ with pkgs;
>  
>    asciidoctorj = callPackage ../tools/typesetting/asciidoctorj { };
>  
> +  asciidoctor-web-pdf-unwrapped = callPackage ../tools/typesetting/asciidoctor-web-pdf { };

Yes, the wrapper is only useful for using plugins (like pre-rendered mathjax).
