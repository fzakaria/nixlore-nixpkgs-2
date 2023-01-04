From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Wed, 04 Jan 2023 15:59:13 +0000
Message-ID: <208939.rc1061636202@nixpkgs.nixlore.dev>
In-Reply-To: <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev> <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#discussion_r1061636202
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  dontConfigure = true;
> +
> +  doCheck = false;
> +  pythonImportsCheck = [ "orangecanvas" ];
> +
> +  meta = with lib; {
> +    description = "A framework for building graphical user interfaces for editing workflows";
> +    longDescription = "It is a component used to build the Orange Canvas (http://orange.biolab.si) data-mining application (for which it was developed in the first place).";

```suggestion
    longDescription = ''
      It is a component used to build the Orange Canvas (http://orange.biolab.si) data-mining application 
      (for which it was developed in the first place).
    '';
```
