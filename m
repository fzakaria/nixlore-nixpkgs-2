From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbst: init at 0.1.5
Date: Sun, 05 Dec 2021 23:31:47 +0000
Message-ID: <148764.rc762632987@nixpkgs.nixlore.dev>
In-Reply-To: <148764.patch.839f7a1e9c94@nixpkgs.nixlore.dev>
References: <148764@nixpkgs.nixlore.dev> <148764.patch.839f7a1e9c94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148764#discussion_r762632987
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kbst/default.nix b/pkgs/applications/networking/cluster/kbst/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  commit = "9975e41001845dc027057b95481edb5e84155696";
> +  version = "0.1.5";
> +  tag = "v${version}";
> +
> +  src = fetchFromGitHub{
> +    owner = "kbst";
> +    repo = "kbst";
> +    rev = tag;

```suggestion
    rev = "v{version}";
```
