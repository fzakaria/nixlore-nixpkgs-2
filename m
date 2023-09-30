From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feat/tuxmux
Date: Sat, 30 Sep 2023 01:50:34 +0000
Message-ID: <258125.rc1341878675@nixpkgs.nixlore.dev>
In-Reply-To: <258125.patch.832928dff065@nixpkgs.nixlore.dev>
References: <258125@nixpkgs.nixlore.dev> <258125.patch.832928dff065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258125#discussion_r1341878675
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxmux/package.nix b/pkgs/by-name/tu/tuxmux/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "tuxmux";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "edeneast";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-nqTfuZdfU25XQ223pP7HYvz6eAX54IPyVNZTRr6yrU0=";

```suggestion
    hash = "sha256-nqTfuZdfU25XQ223pP7HYvz6eAX54IPyVNZTRr6yrU0=";
```
