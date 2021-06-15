From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GAViewer
Date: Tue, 15 Jun 2021 00:21:24 +0000
Message-ID: <126395.rc651360749@nixpkgs.nixlore.dev>
In-Reply-To: <126395.patch.37c7f67e5598@nixpkgs.nixlore.dev>
References: <126395@nixpkgs.nixlore.dev> <126395.patch.37c7f67e5598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126395#discussion_r651360749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gaviewer/default.nix b/pkgs/applications/science/math/gaviewer/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      * view results of your own derivations
> +      * test correctness of formulas by trying them in various circumstances
> +      * generate personal figures for your own geometric algebra presentation (please refer properly to GAViewer if you do)
> +    '';
> +    homepage = "https://geometricalgebra.org";
> +    downloadPage = "https://geometricalgebra.org/gaviewer_download.html";
> +    maintainers = with maintainers; [ oliverevans96 ];
> +    license = with licenses; gpl2;

Do you know if the license is gpl2 or gpl2Plus?

```suggestion
    license = licenses.gpl2;
```
