From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: 4.26.9 -> 5.0.7
Date: Sun, 09 Jan 2022 14:11:26 +0000
Message-ID: <153461.rc780786712@nixpkgs.nixlore.dev>
In-Reply-To: <153461.patch.d230a3fd7589@nixpkgs.nixlore.dev>
References: <153461@nixpkgs.nixlore.dev> <153461.patch.d230a3fd7589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153461#discussion_r780786712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
> @@ -1,50 +1,25 @@
> [...]
>      description = "Symfony CLI";
> -    homepage = "https://symfony.com/download";
> -    license = licenses.unfree;
> +    homepage = "https://github.com/symfony-cli/symfony-cli";
> +    license = licenses.agpl3Plus;
>      maintainers = with maintainers; [ drupol ];
> -    platforms = [ "x86_64-linux" "aarch64-linux" "i686-linux" "x86_64-darwin" ];
> +    platforms = platforms.linux ++ platforms.darwin;

Does not Go set these by default?
