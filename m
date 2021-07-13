From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspace-cli: init at 1.5.1
Date: Tue, 13 Jul 2021 21:04:35 +0000
Message-ID: <130063.rc669109483@nixpkgs.nixlore.dev>
In-Reply-To: <130063.patch.79c92e4f060d@nixpkgs.nixlore.dev>
References: <130063@nixpkgs.nixlore.dev> <130063.patch.79c92e4f060d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130063#discussion_r669109483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -35,6 +35,25 @@ let
> [...]
>  
> +    hyperspace-cli = super."@hyperspace/cli".override {
> +      nativeBuildInputs = [
> +          pkgs.makeWrapper
> +          pkgs.libtool
> +          pkgs.autoconf
> +          pkgs.automake
> +      ];

```suggestion
      nativeBuildInputs = with pkgs; [
        makeWrapper
        libtool
        autoconf
        automake
      ];
```
