From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Mon, 26 Jul 2021 14:11:26 +0000
Message-ID: <131255.rc676641200@nixpkgs.nixlore.dev>
In-Reply-To: <131255.patch.c5e0a9980b4f@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev> <131255.patch.c5e0a9980b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#discussion_r676641200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nitter/default.nix b/pkgs/servers/nitter/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +    owner = "zedeus";
> +    repo = "redis";
> +    rev = "94bcbf1";
> +    sha256 = "1p9zv4f4lqrjqa8fk98cb89b9fzlf866jc584ll9sws14904i80j";
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "nitter";
> +  version = "2021-07-18";

```suggestion
  version = "unstable-2021-07-18";
```
