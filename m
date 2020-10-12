From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grex: init at 1.1.0
Date: Mon, 12 Oct 2020 07:19:52 +0000
Message-ID: <100173.rc503086069@nixpkgs.nixlore.dev>
In-Reply-To: <100173.patch.e362ce119b10@nixpkgs.nixlore.dev>
References: <100173@nixpkgs.nixlore.dev> <100173.patch.e362ce119b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100173#discussion_r503086069
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grex/default.nix b/pkgs/tools/misc/grex/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "grex";
> +  version = "1.1.0";
> +
> +  cargoSha256 = "0kf2n2j7kfrfzid1h2gd0qf53fah0hpyrrlh2k5vrhd0panv3bwc";
> +
> +  src = fetchFromGitHub {
> +    owner = "pemistahl";
> +    repo = "grex";

what about :

```suggestion
    repo = pname;
```
