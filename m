From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: 21.06.0.28 -> 21.08.0.40; add glib-networking dependency
Date: Sun, 26 Sep 2021 14:30:43 +0000
Message-ID: <138109.rc716212824@nixpkgs.nixlore.dev>
In-Reply-To: <138109.patch.439c13bf15cd@nixpkgs.nixlore.dev>
References: <138109@nixpkgs.nixlore.dev> <138109.patch.439c13bf15cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138109#discussion_r716212824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/sources.nix b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
> @@ -100,6 +100,17 @@ let
>        x86suffix = "28";
>        homepage  = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
>      };
> +
> +    "21.08.0" = {

```suggestion
    "21.08.0" = {
```
