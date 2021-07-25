From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sun, 25 Jul 2021 06:57:21 +0000
Message-ID: <130380.rc676095907@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.75473c2d7002@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.75473c2d7002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r676095907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-settings-daemon/3.38/default.nix b/pkgs/desktops/gnome/core/gnome-settings-daemon/3.38/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +  passthru = {
> +    updateScript = gnome.updateScript {
> +      packageName = pname;
> +      attrPath = "gnome.${pname}";
> +    };
> +  };
> +
> +  meta = {

```suggestion
  meta = with lib; {
```

this is preferred.
