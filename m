From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add fuzzel
Date: Mon, 06 Jul 2020 03:56:28 +0000
Message-ID: <92390.rc449971567@nixpkgs.nixlore.dev>
In-Reply-To: <92390.patch.be489bc04f01@nixpkgs.nixlore.dev>
References: <92390@nixpkgs.nixlore.dev> <92390.patch.be489bc04f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92390#discussion_r449971567
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tllist/default.nix b/pkgs/development/libraries/tllist/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkgconfig meson ninja
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://codeberg.org/dnkl/tllist";
> +    description = "A C header file only implementation of a typed linked list";

```suggestion
    description = "C header file only implementation of a typed linked list";
```
