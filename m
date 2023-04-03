From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecrypt: init at 4.8
Date: Mon, 03 Apr 2023 17:11:55 +0000
Message-ID: <224383.rc1156234431@nixpkgs.nixlore.dev>
In-Reply-To: <224383.rc1155555394@nixpkgs.nixlore.dev>
References: <224383@nixpkgs.nixlore.dev> <224383.rc1155555394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224383#discussion_r1156234431
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cdecrypt/default.nix b/pkgs/development/tools/cdecrypt/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "cdecrypt";
> +  version = "4.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "VitaSmith";
> +    repo = "cdecrypt";
> +    rev = "v${version}";
> +    sha256 = "PyT60RDyp1/Co/7WHC0+KrsnrDeTJ605x1pt4OmlGYg=";

change applied in rebased commit.
