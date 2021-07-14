From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] applications/networking: /s/name/pname&version/
Date: Wed, 14 Jul 2021 00:18:19 +0000
Message-ID: <129359.rc669192885@nixpkgs.nixlore.dev>
In-Reply-To: <129359.patch.f339344359c9@nixpkgs.nixlore.dev>
References: <129359@nixpkgs.nixlore.dev> <129359.patch.f339344359c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129359#discussion_r669192885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/irssi/fish/default.nix b/pkgs/applications/networking/irc/irssi/fish/default.nix
> @@ -1,12 +1,14 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/falsovsky/FiSH-irssi/tarball/e98156bebd";
> -    name = "${name}.tar.gz";
> -    sha256 = "1ndr51qrg66h1mfzacwzl1vd6lj39pdc4p4z5iihrj4r2f6gk11a";
> +  src = fetchFromGitHub {
> +    owner = "falsovsky";
> +    repo = "FiSH-irssi";
> +    rev = "e98156bebd";

```suggestion
    rev = "e98156bebd8c150bf100b3a0356e7103bb5c20e6";
```
