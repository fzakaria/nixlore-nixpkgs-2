From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 08:14:17 +0000
Message-ID: <223749.rc1152897820@nixpkgs.nixlore.dev>
In-Reply-To: <223749.patch.a14d424d8512@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.patch.a14d424d8512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1152897820
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wgautomesh/default.nix b/pkgs/tools/networking/wgautomesh/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "wgautomesh";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitea {
> +    domain = "git.deuxfleurs.fr";
> +    owner = "Deuxfleurs";
> +    repo = "wgautomesh";
> +    rev = "v0.1.0";

```suggestion
    rev = "v${version}";
```
