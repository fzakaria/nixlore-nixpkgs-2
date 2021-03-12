From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tektoncd-cli: 0.16.0 -> 0.17.0
Date: Fri, 12 Mar 2021 20:47:14 +0000
Message-ID: <116036.rc593440632@nixpkgs.nixlore.dev>
In-Reply-To: <116036.patch.f95f765b338f@nixpkgs.nixlore.dev>
References: <116036@nixpkgs.nixlore.dev> <116036.patch.f95f765b338f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116036#discussion_r593440632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -40,6 +37,15 @@ buildGoModule rec {
> [...]
> +    runHook preInstallCheck
> +    $out/bin/tkn --help
> +    $out/bin/tkn version | grep "Client version: ${version}"
> +    runHook postInstallCheck
> +  '';
> +
> +
>    meta = with lib; {

```suggestion
  '';

  meta = with lib; {
```
