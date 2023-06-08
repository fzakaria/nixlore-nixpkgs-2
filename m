From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodes: init at 1.3.0
Date: Thu, 08 Jun 2023 21:58:08 +0000
Message-ID: <227980.rc1223591015@nixpkgs.nixlore.dev>
In-Reply-To: <227980.patch.be2631923659@nixpkgs.nixlore.dev>
References: <227980@nixpkgs.nixlore.dev> <227980.patch.be2631923659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227980#discussion_r1223591015
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcodes/default.nix b/pkgs/development/tools/xcodes/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  meta = with lib; {
> +    description = "Command-line tool to install and switch between multiple versions of Xcode";
> +    homepage = "https://github.com/XcodesOrg/xcodes";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ _0x120581f ];
> +    platforms = platforms.darwin;
> +  };
> +}); in self

The `let/in` clause is not necessary here.
