From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sat, 22 May 2021 18:30:33 +0000
Message-ID: <118921.rc637436363@nixpkgs.nixlore.dev>
In-Reply-To: <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r637436363
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,189 @@
> [...]
> +  '';
> +  meta = {
> +    platform = "x86_64-linux";
> +    homepage = https://unvanquished.net/;
> +    downloadPage = https://unvanquished.net/download/;
> +    description = "A fast paced, first person strategy game";
> +    maintainers = with lib.maintainers; [ afontain ];
> +    license = with lib.licenses; [ mit gpl3Only zlib cc-by-sa-25 ];

i still get this issue. i don't remember what we concluded about it

`derivation 'unvanquished-0.52.0' has invalid meta attribute 'license'`
