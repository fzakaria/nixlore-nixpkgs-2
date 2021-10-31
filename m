From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Sun, 31 Oct 2021 21:42:22 +0000
Message-ID: <142708.rc739880111@nixpkgs.nixlore.dev>
In-Reply-To: <142708.patch.c3cd0c0a74c8@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.patch.c3cd0c0a74c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r739880111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gaphas/default.nix b/pkgs/development/python-modules/gaphas/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pythonImportsCheck = [ "gaphas" ];
> +
> +  meta = with lib; {
> +    description = "GTK+ based diagramming widget";
> +    maintainers = with maintainers; [ wolfangaukang ];
> +    homepage = "https://github.com/gaphor/gaphas";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;

```suggestion
```
