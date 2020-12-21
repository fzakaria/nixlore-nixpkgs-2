From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: init at 2.1.36
Date: Mon, 21 Dec 2020 05:33:26 +0000
Message-ID: <106638.rc546516988@nixpkgs.nixlore.dev>
In-Reply-To: <106638.patch.847b317a95f1@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev> <106638.patch.847b317a95f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638#discussion_r546516988
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -0,0 +1,67 @@
> [...]
> +  };
> +
> +  dmg = fetchurl {
> +    url = "https://github.com/ankitects/anki/releases/download/${version}/anki-${version}-mac.dmg";
> +    sha256 = "1i6iidm5h8r9g801mvqxi2av03qdw3lr28056fv5ixnb5dq2wqim";
> +  };
> +
> +  meta = with lib; {

```suggestion
  meta = with stdenv.lib; {
```
is a bit more common
