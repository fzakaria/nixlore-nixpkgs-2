From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Wed, 04 Jan 2023 15:58:49 +0000
Message-ID: <208939.rc1061635730@nixpkgs.nixlore.dev>
In-Reply-To: <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev> <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#discussion_r1061635730
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  dontConfigure = true;
> +
> +  doCheck = false;
> +  pythonImportsCheck = [ "AnyQt" ];
> +
> +  meta = with lib; {
> +    description = "A PyQt/PySide compatibility layer";
> +    homepage = "https://github.com/ales-erjavec/anyqt";

Personally I don't care to which target we link but one could suggest to link to the documentation.

```suggestion
    homepage = "https://anyqt.readthedocs.io";
```
