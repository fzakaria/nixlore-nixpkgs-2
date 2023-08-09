From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-defer: init at unstable-2022-06-13
Date: Wed, 09 Aug 2023 22:19:50 +0000
Message-ID: <245899.rc1289266916@nixpkgs.nixlore.dev>
In-Reply-To: <245899.rc1288269049@nixpkgs.nixlore.dev>
References: <245899@nixpkgs.nixlore.dev> <245899.rc1288269049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245899#discussion_r1289266916
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-defer/default.nix b/pkgs/shells/zsh/zsh-defer/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    mkdir -p $out/share/zsh-defer
> +    cp zsh-defer* $out/share/zsh-defer
> +  '';
> +
> +  meta = with lib; {
> +    description = "Deferred execution of zsh commands";
> +    homepage = "https://github.com/romkatv/zsh-defer";
> +    license = licenses.gpl3;

@deejayem TY for the link, fixed!
