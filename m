From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-desktop: init at 3.5.7
Date: Tue, 12 Oct 2021 13:07:08 +0000
Message-ID: <141362.rc727118839@nixpkgs.nixlore.dev>
In-Reply-To: <141362.patch.54294332aaa7@nixpkgs.nixlore.dev>
References: <141362@nixpkgs.nixlore.dev> <141362.patch.54294332aaa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141362#discussion_r727118839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix
> @@ -0,0 +1,58 @@
> [...]
> + stdenv.mkDerivation rec {
> +     name = "rocketchat-desktop";
> +     pname = "rocketchat-desktop";
> +     version = "3.5.7";
> +
> +     src = fetchurl {
> +       url = "https://github.com/RocketChat/Rocket.Chat.Electron/releases/download/${version}/rocketchat_${version}_amd64.deb";
> +       name = "${name}.deb";

```suggestion
       name = "${pname}.deb";
```
