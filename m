From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: init at 8.0.0
Date: Sun, 03 Jul 2022 12:18:14 +0000
Message-ID: <179990.rc912478395@nixpkgs.nixlore.dev>
In-Reply-To: <179990.patch.b151a79d106b@nixpkgs.nixlore.dev>
References: <179990@nixpkgs.nixlore.dev> <179990.patch.b151a79d106b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179990#discussion_r912478395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/renpy/default.nix b/pkgs/development/interpreters/renpy/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ shadowrz ];
> +  };
> +
> +  src = fetchFromGitHub {
> +    owner = "renpy";
> +    repo = "renpy";
> +    rev = "8.0.0.22062402";

```suggestion
    rev = version;
```
