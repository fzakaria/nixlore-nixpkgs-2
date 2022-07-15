From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.testcontainers: init at 3.5.0
Date: Fri, 15 Jul 2022 14:17:49 +0000
Message-ID: <181584.rc922211609@nixpkgs.nixlore.dev>
In-Reply-To: <181584.patch.4f3f9c5b02df@nixpkgs.nixlore.dev>
References: <181584@nixpkgs.nixlore.dev> <181584.patch.4f3f9c5b02df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181584#discussion_r922211609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "testcontainers"
> +  ];
> +
> +  meta = with lib; {
> +    description = ''
> +      Lightweight, throwaway instances of common databases, Selenium web
> +      browsers, or anything else that can run in a Docker container
> +    '';

```suggestion
    longDescription = ''
      Lightweight, throwaway instances of common databases, Selenium web
      browsers, or anything else that can run in a Docker container
    '';
```
