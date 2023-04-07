From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: init at unstable-2023-04-07
Date: Fri, 07 Apr 2023 21:15:41 +0000
Message-ID: <210667.rc1160968594@nixpkgs.nixlore.dev>
In-Reply-To: <210667.patch.d0242fd7fe1a@nixpkgs.nixlore.dev>
References: <210667@nixpkgs.nixlore.dev> <210667.patch.d0242fd7fe1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210667#discussion_r1160968594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/discordo/default.nix b/pkgs/applications/networking/discordo/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/discordo \
> +      --prefix PATH : ${lib.makeBinPath [ xsel wl-clipboard ]}
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "A lightweight, secure, and feature-rich Discord terminal client";

```suggestion
    description = "Lightweight, secure, and feature-rich Discord terminal client";
```
