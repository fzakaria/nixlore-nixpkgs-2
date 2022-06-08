From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmqcc: init at unstable-2021-07-09
Date: Wed, 08 Jun 2022 01:02:31 +0000
Message-ID: <176565.rc891825435@nixpkgs.nixlore.dev>
In-Reply-To: <176565.patch.13712fce0efb@nixpkgs.nixlore.dev>
References: <176565@nixpkgs.nixlore.dev> <176565.patch.13712fce0efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176565#discussion_r891825435
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gmqcc/default.nix b/pkgs/development/compilers/gmqcc/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      mkdir -p $out/bin
> +      install -m755 gmqcc $out/bin
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {
> +      description = "A modern QuakeC compiler";

I would suggest the following order:
- first, `homepage`;
- then, short `description`;
- then, `longDescription`;
- then the other things in alphabetical ordering
