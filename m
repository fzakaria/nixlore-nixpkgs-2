From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Wed, 23 Mar 2022 06:36:43 +0000
Message-ID: <164372.rc832895917@nixpkgs.nixlore.dev>
In-Reply-To: <164372.patch.34d0b8601c75@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.patch.34d0b8601c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r832895917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    # Currently only bash completions are provided
> +    go run main.go completion bash > $out/${pname}.bash
> +    installShellCompletion --bash --name ${pname}.bash $out/${pname}.bash
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Command line interface for managing and enhancing git commit messages with co-authors";

```suggestion
    description = "Command line interface for managing and enhancing git commit messages with co-authors";
```
