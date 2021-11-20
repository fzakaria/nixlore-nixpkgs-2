From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubecolor: init at 0.0.20
Date: Sat, 20 Nov 2021 13:15:44 +0000
Message-ID: <146742.rc753674317@nixpkgs.nixlore.dev>
In-Reply-To: <146742.patch.aa873349431f@nixpkgs.nixlore.dev>
References: <146742@nixpkgs.nixlore.dev> <146742.patch.aa873349431f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146742#discussion_r753674317
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubecolor/default.nix b/pkgs/applications/networking/cluster/kubecolor/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildGoModule rec {
> +  pname = "kubecolor";
> +  version = "v0.0.20";
> +
> +  src = fetchFromGitHub {
> +    owner = "hidetatz";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```
