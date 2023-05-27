From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8sgpt: init at 0.3.5
Date: Sat, 27 May 2023 17:08:33 +0000
Message-ID: <230061.rc1208067548@nixpkgs.nixlore.dev>
In-Reply-To: <230061.patch.a4c6fca3200a@nixpkgs.nixlore.dev>
References: <230061@nixpkgs.nixlore.dev> <230061.patch.a4c6fca3200a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230061#discussion_r1208067548
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k8sgpt/default.nix b/pkgs/applications/networking/cluster/k8sgpt/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "k8sgpt";
> +  version = "0.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "k8sgpt-ai";
> +    repo = "k8sgpt";
> +    rev = "v${version}";
> +    Hash = "sha256-AUUcC9S1+83ZlOH/LEG+QXstxpr8949JbqFMF9hIiVE=";

```suggestion
    hash = "sha256-AUUcC9S1+83ZlOH/LEG+QXstxpr8949JbqFMF9hIiVE=";
```

Typo. Fixes eval :)

Edit: Please also retitle your commit message to `k8sgpt: init at 0.3.5` instead. Thank you!
