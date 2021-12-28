From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: 2021.7.28-treviso-2 -> 2021.12.14-treviso-4
Date: Tue, 28 Dec 2021 00:20:02 +0000
Message-ID: <152015.rc775678106@nixpkgs.nixlore.dev>
In-Reply-To: <152015.rc775677282@nixpkgs.nixlore.dev>
References: <152015@nixpkgs.nixlore.dev> <152015.rc775677282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152015#discussion_r775678106
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -3,18 +3,18 @@
> [...]
> +  version = "2021.12.14-treviso-4";
>  
>    src = fetchFromGitHub {
>      owner = "bottlesdevs";
>      repo = pname;
>      rev = version;
> -    sha256 = "0kvwcajm9izvkwfg7ir7bks39bpc665idwa8mc8d536ajyjriysn";
> +    hash = "sha256-Lbqw/M37PUmf2af8B+G4IySifoTfBwMXw9UmeymWiNM=";

> An alternative – and supposedly preferred – way of specifying hashes are so-called "SRI hashes". They're pretty simple, as the hash contains the algorithm used and always is in base64: 

https://nixos.wiki/wiki/Nix_Hash
