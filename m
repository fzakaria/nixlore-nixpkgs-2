From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Fri, 12 Mar 2021 20:44:06 +0000
Message-ID: <116067.rc593439074@nixpkgs.nixlore.dev>
In-Reply-To: <116067.patch.0b4245c392ed@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.patch.0b4245c392ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r593439074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/default.nix b/pkgs/tools/misc/empty/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # Allow the installation previx to be overridden, and fix the CC parameter
> +  # order.
> +  patches = [ ./allow-prefix-override.patch ./fix-cc-parameter-order.patch ];
> +
> +  meta = with lib; {
> +    homepage = "https://empty.sourceforge.net";
> +    description =
> +      "A program to run processes and applications under pseudo-terminal (PTY) sessions and replace TCL/Expect with a simple shell-tool";

```suggestion
    description = "A program to run processes and applications under pseudo-terminal (PTY) sessions and replace TCL/Expect with a simple shell-tool";
```
