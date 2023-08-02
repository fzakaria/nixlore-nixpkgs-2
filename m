From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: init at 0.3.7
Date: Wed, 02 Aug 2023 16:39:55 +0000
Message-ID: <246788.rc1282171043@nixpkgs.nixlore.dev>
In-Reply-To: <246788.patch.662712806f99@nixpkgs.nixlore.dev>
References: <246788@nixpkgs.nixlore.dev> <246788.patch.662712806f99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246788#discussion_r1282171043
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  doCheck = false;
> +  dontWrapGApps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "nwg-piotr";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "sha256-Y405ZeOSpc1aPKEzFdvlgJgpGAi9HUR+Hvx63uYdp88=";

```suggestion
    hash = "sha256-Y405ZeOSpc1aPKEzFdvlgJgpGAi9HUR+Hvx63uYdp88=";
```
