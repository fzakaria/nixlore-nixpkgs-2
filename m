From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-git: init at 0.6.4
Date: Sun, 18 Apr 2021 03:11:58 +0000
Message-ID: <119642.rc615333705@nixpkgs.nixlore.dev>
In-Reply-To: <119642.patch.0ed5aa8f6ad3@nixpkgs.nixlore.dev>
References: <119642@nixpkgs.nixlore.dev> <119642.patch.0ed5aa8f6ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119642#discussion_r615333705
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/oh-my-git/default.nix b/pkgs/games/oh-my-git/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://ohmygit.org/";
> +    description = "An interactive Git learning game";
> +    license = with licenses; [ blueOak100 ];
> +    platforms   = [ "x86_64-linux" ];

that's a good start. can this package also work on arm, riscv, darwin, windows with few changes?
