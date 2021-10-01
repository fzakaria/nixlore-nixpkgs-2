From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natls: init at 2.1.14
Date: Fri, 01 Oct 2021 12:06:02 +0000
Message-ID: <140126.rc720189170@nixpkgs.nixlore.dev>
In-Reply-To: <140126.patch.8a19707fc4ca@nixpkgs.nixlore.dev>
References: <140126@nixpkgs.nixlore.dev> <140126.patch.8a19707fc4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140126#discussion_r720189170
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/natls/default.nix b/pkgs/tools/misc/natls/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  cargoSha256 = "sha256-Am4HmfmhskKxcp1iWod5z3caHwsdo31qCaVi0UxTXAg=";
> +
> +  meta = with lib; {
> +    description = "the 'ls' replacement you never knew you needed";
> +    homepage = "https://github.com/willdoescode/nat";
> +    license = licenses.mit;
> +    platforms = platforms.all;

`buildRustPackage` defaults to `rustc.meta.platforms`
```suggestion
```
