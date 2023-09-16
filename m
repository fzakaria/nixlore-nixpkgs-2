From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] furnace: 0.6pre9 -> 0.6pre16
Date: Sat, 16 Sep 2023 15:46:18 +0000
Message-ID: <254979.rc1327976458@nixpkgs.nixlore.dev>
In-Reply-To: <254979.patch.f35ea03c3ace@nixpkgs.nixlore.dev>
References: <254979@nixpkgs.nixlore.dev> <254979.patch.f35ea03c3ace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254979#discussion_r1327976458
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
> @@ -18,18 +18,22 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "tildearrow";
>      repo = "furnace";
>      rev = "v${version}";
>      fetchSubmodules = true;
> -    sha256 = "sha256-i7/NN179Wyr1FqNlgryyFtishFr5EY1HI6BRQKby/6E=";
> +    sha256 = "sha256-n66Bv8xB/0KMJYoMILxsaKoaX+E0OFGI3QGqhxKTFUQ=";

```suggestion
    hash = "sha256-n66Bv8xB/0KMJYoMILxsaKoaX+E0OFGI3QGqhxKTFUQ=";
```
