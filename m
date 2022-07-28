From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Thu, 28 Jul 2022 19:18:47 +0000
Message-ID: <180732.rc932590786@nixpkgs.nixlore.dev>
In-Reply-To: <180732.patch.a1499d28092b@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.patch.a1499d28092b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r932590786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/crossguid/default.nix b/pkgs/development/libraries/crossguid/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = lib.optional stdenv.isLinux libuuid;
> +
> +  meta = with lib; {
> +    description = "Lightweight cross platform C++ GUID/UUID library";
> +    license = licenses.mit;
> +    homepage = "https://github.com/graeme-hill/crossguid";
> +    maintainers = with maintainers; [ lilyinstarlight ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
