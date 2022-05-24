From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxt-python: init at 3.0.1
Date: Tue, 24 May 2022 14:22:56 +0000
Message-ID: <174212.rc880578963@nixpkgs.nixlore.dev>
In-Reply-To: <174212.patch.fb17a97f1728@nixpkgs.nixlore.dev>
References: <174212@nixpkgs.nixlore.dev> <174212.patch.fb17a97f1728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174212#discussion_r880578963
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nxt-python/default.nix b/pkgs/development/python-modules/nxt-python/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  propagatedBuildInputs = [ pyusb pybluez pytest git ];
> +
> +  meta = with lib; {
> +    description = "Python driver/interface for Lego Mindstorms NXT robot";
> +    homepage = "https://github.com/schodet/nxt-python";
> +    license = licenses.gpl3;
> +    platforms = platforms.unix ++ platforms.darwin ++ platforms.windows;

```suggestion
```
Apart from windows (which nix doesn't support) that's already default with buildPythonPackage
