From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elementary-planner: hardcoded themes & vala 0.56 fixes
Date: Thu, 17 Mar 2022 09:07:55 +0000
Message-ID: <164555.rc828897155@nixpkgs.nixlore.dev>
In-Reply-To: <164555.patch.4d201e7ae5b5@nixpkgs.nixlore.dev>
References: <164555@nixpkgs.nixlore.dev> <164555.patch.4d201e7ae5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164555#discussion_r828897155
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/elementary-planner/default.nix b/pkgs/applications/office/elementary-planner/default.nix
> @@ -72,6 +83,8 @@ stdenv.mkDerivation rec {
>      gappsWrapperArgs+=(
>        # the theme is hardcoded
>        --prefix XDG_DATA_DIRS : "${pantheon.elementary-gtk-theme}/share"
> +      # the icon is hardcoded

```suggestion
      # the icon theme is hardcoded
```
