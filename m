From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbolic-preview: init at 0.0.2
Date: Sat, 20 Nov 2021 13:09:39 +0000
Message-ID: <146756.rc753673780@nixpkgs.nixlore.dev>
In-Reply-To: <146756.patch.3bdeac168a6f@nixpkgs.nixlore.dev>
References: <146756@nixpkgs.nixlore.dev> <146756.patch.3bdeac168a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146756#discussion_r753673780
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/symbolic-preview/default.nix b/pkgs/applications/graphics/symbolic-preview/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.gnome.org/World/design/symbolic-preview";
> +    description = "Symbolics made easy";
> +    maintainers = with maintainers; [ qyliss ];
> +    license = licenses.gpl3Plus;
> +    platorms = lib.platforms.unix;

```suggestion
    platorms = platforms.unix;
```
