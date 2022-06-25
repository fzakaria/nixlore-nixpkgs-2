From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldtk: init at 1.1.3
Date: Sat, 25 Jun 2022 22:46:32 +0000
Message-ID: <178896.rc906731684@nixpkgs.nixlore.dev>
In-Reply-To: <178896.patch.cdecf66640f2@nixpkgs.nixlore.dev>
References: <178896@nixpkgs.nixlore.dev> <178896.patch.cdecf66640f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178896#discussion_r906731684
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ldtk/default.nix b/pkgs/applications/editors/ldtk/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://ldtk.io/";
> +    description = "Modern, lightweight and efficient 2D level editor";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

I doubt it. Maybe `[ "x86_64-linux" ]`?
