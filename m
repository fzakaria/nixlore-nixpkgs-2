From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarml: init at unstable-2023-06-25
Date: Tue, 24 Jan 2023 08:51:34 +0000
Message-ID: <205407.rc1084966097@nixpkgs.nixlore.dev>
In-Reply-To: <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
References: <205407@nixpkgs.nixlore.dev> <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205407#discussion_r1084966097
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lunarml/default.nix b/pkgs/development/compilers/lunarml/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Standard ML compiler that produces Lua/JavaScript";
> +    homepage = "https://github.com/minoki/LunarML";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ toastal ];
> +    platforms = mlton.meta.platforms;

@gebner is this an okay way to do `platforms`?
