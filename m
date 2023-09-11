From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tau-hydrogen: init at 1.0.11
Date: Mon, 11 Sep 2023 23:06:43 +0000
Message-ID: <251846.rc1322164920@nixpkgs.nixlore.dev>
In-Reply-To: <251846.patch.ef8ed516be80@nixpkgs.nixlore.dev>
References: <251846@nixpkgs.nixlore.dev> <251846.patch.ef8ed516be80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251846#discussion_r1322164920
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/tau-hydrogen/default.nix b/pkgs/data/icons/tau-hydrogen/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "tau-hydrogen";
> +    rev = finalAttrs.version;
> +    hash = "sha256-ECrRWWS/Am0lfCIJw/BVZg53oLw79Im8d8KgAYxE+pw=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    dart-sass

Is dart-sass actually used for anything? I can't tell that it is from the upstream repo and it builds fine without it

```suggestion
```
