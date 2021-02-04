From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editorconfig-checker: 2.3.1 -> 2.3.3
Date: Thu, 04 Feb 2021 01:15:45 +0000
Message-ID: <111744.rc569873899@nixpkgs.nixlore.dev>
In-Reply-To: <111744.patch.5fbd84c60e0a@nixpkgs.nixlore.dev>
References: <111744@nixpkgs.nixlore.dev> <111744.patch.5fbd84c60e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111744#discussion_r569873899
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/editorconfig-checker/default.nix b/pkgs/development/tools/misc/editorconfig-checker/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    sha256 = "0c7mainlwn3pd9q6i1f82m5znv8m6fs15zq7nrbm04fy554h0pzz";
> +    sha256 = "sha256-u3gTzsAoV4fgQjsnONIIGFE/Y02bKbCTg30O9FTI2/w=";
>    };
>  
> -  vendorSha256 = "1z4j8vm9mnhjhhmhlj0ycs8b1wpm7lhsfqjnk7w8gfapvj3yfk6h";
> +  vendorSha256 = "sha256-0Eznh9xXuYf4mVZipyE99fKwkGYeSAorhBLamupGkvw=";
>  
>    doCheck = false;

Not sure why it's false, but I tested it locally on macOS at least.
