From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: init at 0.9.8
Date: Sat, 26 Nov 2022 08:53:43 +0000
Message-ID: <202698.rc1032759819@nixpkgs.nixlore.dev>
In-Reply-To: <202698.patch.f5339d2339eb@nixpkgs.nixlore.dev>
References: <202698@nixpkgs.nixlore.dev> <202698.patch.f5339d2339eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202698#discussion_r1032759819
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/honk/default.nix b/pkgs/servers/honk/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/${pname}
> +    mkdir -p $out/share/doc/${pname}
> +    mkdir -p $out/share/man/man{1,3,5,7,8}
> +
> +    ls docs

```suggestion
```
