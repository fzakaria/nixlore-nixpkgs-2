From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 23 Nov 2020 09:13:06 +0000
Message-ID: <104658.rc528556829@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.f67f57e0f14f@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.f67f57e0f14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r528556829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xcb-imdkit/default.nix b/pkgs/development/libraries/xcb-imdkit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "xcb-imdkit";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "fcitx";
> +    repo = "xcb-imdkit";
> +    rev = "${version}";

```suggestion
    rev = version;
```
