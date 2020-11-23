From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 23 Nov 2020 09:14:38 +0000
Message-ID: <104658.rc528557746@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.85a30b1fd8b8@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.85a30b1fd8b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r528557746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "fcitx5";
> +  version = "5.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "fcitx";
> +    repo = "fcitx5";
> +    rev = "${version}";

```suggestion
    rev = version;
```
