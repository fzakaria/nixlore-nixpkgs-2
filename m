From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] swww: init at 0.7.2
Date: Sat, 04 Feb 2023 14:23:45 +0000
Message-ID: <202280.rc1096542949@nixpkgs.nixlore.dev>
In-Reply-To: <202280.patch.514178918f7f@nixpkgs.nixlore.dev>
References: <202280@nixpkgs.nixlore.dev> <202280.patch.514178918f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202280#discussion_r1096542949
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swww/default.nix b/pkgs/tools/wayland/swww/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "swww";
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Horus645";
> +    repo = pname;
> +    rev = "v0.7.0";
> +    sha256 = "ofJTL+9izMmwENaEVYQ7rjpoEFR1J2szkJxzYb09N7g=";

```suggestion
    rev = "refs/tags/v${version}";
    hash = "sha256-ofJTL+9izMmwENaEVYQ7rjpoEFR1J2szkJxzYb09N7g=";
```
