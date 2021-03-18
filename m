From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunwait: init at 20201026
Date: Thu, 18 Mar 2021 19:05:18 +0000
Message-ID: <116762.rc597162467@nixpkgs.nixlore.dev>
In-Reply-To: <116762.patch.7b84d5dae27b@nixpkgs.nixlore.dev>
References: <116762@nixpkgs.nixlore.dev> <116762.patch.7b84d5dae27b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116762#discussion_r597162467
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sunwait/default.nix b/pkgs/applications/misc/sunwait/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "risacher";
> +    repo = "sunwait";
> +    rev = "102cb417ecbb7a3757ba9ee4b94d6db3225124c4";
> +    sha256 = "0cs8rdcnzsl10zia2k49a6c2z6gvp5rnf31sgn3hn5c7kgy7l3ax";
> +  };
> +
> +  installPhase = ''
> +    install -Dm755 sunwait $out/bin/sunwait

```suggestion
    install -Dm755 sunwait -t $out/bin
```
