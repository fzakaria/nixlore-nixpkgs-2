From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 28 Mar 2022 12:15:22 +0000
Message-ID: <165484.rc836362294@nixpkgs.nixlore.dev>
In-Reply-To: <165484.patch.8fe808d10a12@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.patch.8fe808d10a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r836362294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "devito";
> +  # grabbing the commit that has NixOS compatibility fix
> +  version = "4.6.2-bbad3b1";
> +
> +  src = fetchFromGitHub {
> +    repo = "devito";
> +    owner = "devitocodes";

```suggestion
    owner = "devitocodes";
    repo = "devito";
```
