From: "quag" <quag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutty: init at 0.14
Date: Mon, 25 Sep 2023 02:21:00 +0000
Message-ID: <257156.rc1335316747@nixpkgs.nixlore.dev>
In-Reply-To: <257156.rc1335307965@nixpkgs.nixlore.dev>
References: <257156@nixpkgs.nixlore.dev> <257156.rc1335307965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257156#discussion_r1335316747
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/zutty/default.nix b/pkgs/applications/terminal-emulators/zutty/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "zutty";
> +  version = "0.14";
> +
> +  src = fetchFromGitHub {
> +    owner = "tomscii";
> +    repo = "zutty";
> +    rev = "bc6e0893e91bc0ffd08cb7d15727973de450c3d6";

Oh, sorry. I blindly took the output of nix-prefetch-github as I do when hacking together some temp stuff. Bad habit. I'll change it to the version variable. Thanks for catching it!
