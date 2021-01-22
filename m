From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadered: init at 1.4.1
Date: Fri, 22 Jan 2021 08:59:39 +0000
Message-ID: <100140.rc562481642@nixpkgs.nixlore.dev>
In-Reply-To: <100140.patch.acae9b0336b7@nixpkgs.nixlore.dev>
References: <100140@nixpkgs.nixlore.dev> <100140.patch.acae9b0336b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100140#discussion_r562481642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/shadered/default.nix b/pkgs/development/tools/shadered/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    glm
> +    python3
> +    sfml
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
According to the contributing guide change.
