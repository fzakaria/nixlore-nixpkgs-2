From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testVersion: move from trivial-builders.nix
Date: Thu, 21 Apr 2022 00:57:03 +0000
Message-ID: <169449.rc854687257@nixpkgs.nixlore.dev>
In-Reply-To: <169449.rc854664769@nixpkgs.nixlore.dev>
References: <169449@nixpkgs.nixlore.dev> <169449.rc854664769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169449#discussion_r854687257
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1253,6 +1253,7 @@ mapAliases ({
>    terraform_1_0 = throw "terraform_1_0 has been renamed to terraform_1"; # Added 2021-12-08
>    terraform_1_0_0 = throw "terraform_1_0_0 has been renamed to terraform_1"; # Added 2021-06-15
>    tesseract_4 = throw "'tesseract_4' has been renamed to/replaced by 'tesseract4'"; # Converted to throw 2022-02-22
> +  testVersion = throw "'testVersion' has been moved to 'testers.testVersion'"; # Added 2022-04-20

changed it to a alias
