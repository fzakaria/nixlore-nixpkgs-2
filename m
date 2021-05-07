From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jenkins: Create the `jenkins-cli` command
Date: Fri, 07 May 2021 14:45:00 +0000
Message-ID: <121841.rc628267144@nixpkgs.nixlore.dev>
In-Reply-To: <121841.patch.6f6c649ec606@nixpkgs.nixlore.dev>
References: <121841@nixpkgs.nixlore.dev> <121841.patch.6f6c649ec606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121841#discussion_r628267144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/jenkins/default.nix b/pkgs/development/tools/continuous-integration/jenkins/default.nix
> @@ -10,9 +10,22 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p "$out/bin"
>      mkdir -p "$out/webapps"
> +
>      cp "$src" "$out/webapps/jenkins.war"
> +
> +    #
> +    # Create the `jenkins-cli` command.
> +    #

```suggestion
    # Create the `jenkins-cli` command.
```
