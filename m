From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ev3dev2: init at 2.1.0
Date: Thu, 15 Jul 2021 17:17:16 +0000
Message-ID: <130274.rc670664012@nixpkgs.nixlore.dev>
In-Reply-To: <130274.patch.8fea01070300@nixpkgs.nixlore.dev>
References: <130274@nixpkgs.nixlore.dev> <130274.patch.8fea01070300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130274#discussion_r670664012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ev3dev2/default.nix b/pkgs/development/python-modules/ev3dev2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  checkPhase = ''
> +    chmod -R g+rw ./tests/fake-sys/devices/**/*
> +    python3 -W ignore::ResourceWarning tests/api_tests.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "v2.x Python language bindings for ev3dev";

```suggestion
    description = "Python language bindings for ev3dev";
```
