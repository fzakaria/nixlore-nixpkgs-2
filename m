From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox: init at 3.31
Date: Fri, 22 Oct 2021 10:53:38 +0000
Message-ID: <141868.rc734437527@nixpkgs.nixlore.dev>
In-Reply-To: <141868.patch.0f050987999f@nixpkgs.nixlore.dev>
References: <141868@nixpkgs.nixlore.dev> <141868.patch.0f050987999f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141868#discussion_r734437527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    mkdir -p "$out/share/pixmaps"
> +    ln -s "${icon}" "$out/share/pixmaps/${pname}.png"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Graphical configuration utility for RouterOS-based devices";
> +    homepage = "https://mikrotik.com";
> +    downloadPage = "https:/ /mikrotik.com/download";

```suggestion
    downloadPage = "https://mikrotik.com/download";
```
