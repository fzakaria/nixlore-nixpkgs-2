From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asls: init at 0.4.0
Date: Wed, 01 Jul 2020 15:57:50 +0000
Message-ID: <91133.rc448462451@nixpkgs.nixlore.dev>
In-Reply-To: <91133.patch.a45b66e3d921@nixpkgs.nixlore.dev>
References: <91133@nixpkgs.nixlore.dev> <91133.patch.a45b66e3d921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91133#discussion_r448462451
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/asls/default.nix b/pkgs/development/tools/misc/asls/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "AssemblyScript Language Server";
> +    homepage = https://github.com/saulecabrera/asls;
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.saulecabrera ];

A matter of taste, but I prefer:

```suggestion
    maintainers = with maintainers; [ saulecabrera ];
```
