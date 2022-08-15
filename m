From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add application actions to .desktop file
Date: Mon, 15 Aug 2022 10:59:14 +0000
Message-ID: <186498.rc945617520@nixpkgs.nixlore.dev>
In-Reply-To: <186498.patch.3b1f5eab31b3@nixpkgs.nixlore.dev>
References: <186498@nixpkgs.nixlore.dev> <186498.patch.3b1f5eab31b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186498#discussion_r945617520
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -182,6 +184,16 @@ let
> [...]
> +          new-window = {
> +            name = "New Window";
> +            exec = "${launcherName} --new-window %U";
> +          };
> +          new-private-window = {
> +            name = "New Private Window";
> +            exec = "${launcherName} --private-window %U";
> +          };

```suggestion
          };
          profile-manager-window = {
            name = "Profile Manager";
            exec = "${launcherName} --ProfileManger";
          };
```
