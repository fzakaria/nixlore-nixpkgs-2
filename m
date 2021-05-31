From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Mon, 31 May 2021 11:39:03 +0000
Message-ID: <118921.rc642423991@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc642363194@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc642363194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r642423991
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,189 @@
> [...]
> +  meta = {
> +    platform = "x86_64-linux";
> +    homepage = https://unvanquished.net/;
> +    downloadPage = https://unvanquished.net/download/;
> +    description = "A fast paced, first person strategy game";
> +    maintainers = with lib.maintainers; [ afontain ];
> +    license = with lib.licenses; [
> +      mit gpl3Only lib.licenses.zlib cc-by-sa-25

https://github.com/NixOS/nixpkgs/pull/118921#discussion_r637545264
