From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] husky: init at 8.0.3
Date: Sat, 06 May 2023 22:53:04 +0000
Message-ID: <230346.rc1186755370@nixpkgs.nixlore.dev>
In-Reply-To: <230346@nixpkgs.nixlore.dev>
References: <230346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230346#discussion_r1186755370
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/husky/default.nix b/pkgs/tools/misc/husky/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-KoF2+vikgFyCGjfKeaqkC720UVMuvCIn9ApDPKbudsA=";
> +  };
> +
> +  npmDepsHash = "sha256-u1dndTKvInobva+71yI2vPiwrW9vqzAJ2sDAqT9YJsg=";
> +
> +  meta = with lib; {
> +    description = "Git hooks made easy woof";

```suggestion
    description = "Git hooks made easy 🐶 woof!";
```

Since I really missed that 🐶 emoji from the original description, I asked whether it's alright to use emojis in `meta.description`: https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$9Ppzf3264yieG3FCIsUgdoopnCppS-X1jVn_-VeHoRM 
There's not been a lot of response yet but at least some other packages already use emojis in their descriptions.

Also, another comment from @jtojnar regarding the specific husky description was:
> that is more like a tagline, the description should ideally describe what the package does
