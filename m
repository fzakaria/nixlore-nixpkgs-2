From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-accounting: init at 10.0.12
Date: Sun, 26 Jun 2022 20:15:43 +0000
Message-ID: <179112.rc906865939@nixpkgs.nixlore.dev>
In-Reply-To: <179112.patch.fab54f268a8b@nixpkgs.nixlore.dev>
References: <179112@nixpkgs.nixlore.dev> <179112.patch.fab54f268a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179112#discussion_r906865939
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/banana-accounting/default.nix b/pkgs/applications/office/banana-accounting/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p $out/bin
> +    mv ./* $out
> +    ln -s $out/usr/bin/bananaplus $out/bin/
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Accounting Software for small companies, associations and individuals.";

```suggestion
    description = "Accounting Software for small companies, associations and individuals";
```
