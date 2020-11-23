From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 23 Nov 2020 09:16:26 +0000
Message-ID: <104658.rc528558782@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.5409030ea1a8@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.5409030ea1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r528558782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "fcitx5-gtk";
> +
> +  version = "5.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "fcitx";
> +    repo = "fcitx5-gtk";
> +    rev = "${version}";

```suggestion
    rev = version;
```
