From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrmypdf: 11.7.3 -> 12.3.0
Date: Mon, 19 Jul 2021 11:45:54 +0000
Message-ID: <130175.rc672225697@nixpkgs.nixlore.dev>
In-Reply-To: <130175.rc671740932@nixpkgs.nixlore.dev>
References: <130175@nixpkgs.nixlore.dev> <130175.rc671740932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130175#discussion_r672225697
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ocrmypdf/default.nix b/pkgs/tools/text/ocrmypdf/default.nix
> @@ -30,14 +30,14 @@ let
> [...]
>    disabled = ! python3Packages.isPy3k;
>  
>    src = fetchFromGitHub {
>      owner = "jbarlow83";
>      repo = "OCRmyPDF";
>      rev = "v${version}";
> -    sha256 = "0gs2w9kl5wwrs0hx2sivq3pdvpf3lkaifblwfbz5g31yl770blji";
> +    sha256 = "sha256-gKk49aSgD+mT1Ll+s5bZ2iWUO7onoLwvyX4/Xa8XJNw=";

Would you mind explaining why this is better than the other format? :sweat_smile: I've just copy pasted the hash given by nix when using `lib.fakeSha256`, why isn't that in the right format?
