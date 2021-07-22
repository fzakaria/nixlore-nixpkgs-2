From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-burn: init at 2021-04-29
Date: Thu, 22 Jul 2021 11:31:23 +0000
Message-ID: <130159.rc674714087@nixpkgs.nixlore.dev>
In-Reply-To: <130159.patch.49f3d95f4331@nixpkgs.nixlore.dev>
References: <130159@nixpkgs.nixlore.dev> <130159.patch.49f3d95f4331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130159#discussion_r674714087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpu-burn/default.nix b/pkgs/applications/misc/gpu-burn/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wilicc";
> +    repo = "gpu-burn";
> +    rev = "1e9a84f4bec3b0835c00daace45d79ed6c488edb";
> +    sha256 = "sha256-x+kta81Z08PsBgbf+fzRTXhNXUPBd5w8bST/T5nNiQA=";
> +  };
> +
> +  patchPhase = ''

```suggestion
  postPhase = ''
```
