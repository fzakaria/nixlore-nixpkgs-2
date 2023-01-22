From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Sun, 22 Jan 2023 03:10:44 +0000
Message-ID: <209733.rc1083383897@nixpkgs.nixlore.dev>
In-Reply-To: <209733.patch.d0c759feae0e@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.patch.d0c759feae0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1083383897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A codeplug programming tool for DMR radios";
> +    homepage = "https://dm3mat.darc.de/qdmr/";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ janik _0x4A6F ];
> +    mainProgram = "qdmr";

```suggestion
```
that is the default already
