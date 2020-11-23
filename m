From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 23 Nov 2020 09:13:33 +0000
Message-ID: <104658.rc528557055@nixpkgs.nixlore.dev>
In-Reply-To: <104658.r536282516@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.r536282516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r528557055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5-engines/fcitx5-rime/default.nix b/pkgs/tools/inputmethods/fcitx5-engines/fcitx5-rime/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "fcitx5-rime";
> +  version = "5.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "fcitx";
> +    repo = "fcitx5-rime";
> +    rev = "${version}";

```suggestion
    rev = version;
```
