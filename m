From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flywheel-cli: init at 16.2.0
Date: Sun, 27 Mar 2022 10:18:28 +0000
Message-ID: <165458.rc835884339@nixpkgs.nixlore.dev>
In-Reply-To: <165458.patch.603e9d7b6483@nixpkgs.nixlore.dev>
References: <165458@nixpkgs.nixlore.dev> <165458.patch.603e9d7b6483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165458#discussion_r835884339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/flywheel-cli/default.nix b/pkgs/applications/science/biology/flywheel-cli/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    install -Dt $out/bin ./${os}_amd64/fw
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = ''
> +      A library and command line interface for interacting with a Flywheel site
> +    '';

```suggestion
    description = "Library and command line interface for interacting with a Flywheel site";
```
