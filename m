From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nvidia-docker/podman: refactor nvidia container runtime support
Date: Sat, 09 Jan 2021 16:36:12 +0000
Message-ID: <108862.rc554445771@nixpkgs.nixlore.dev>
In-Reply-To: <108862.patch.8f33bef20fd2@nixpkgs.nixlore.dev>
References: <108862@nixpkgs.nixlore.dev> <108862.patch.8f33bef20fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108862#discussion_r554445771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-runtime/default.nix b/pkgs/applications/virtualization/nvidia-container-runtime/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      echo >&2 "$(tput setaf 3)warning: \$XDG_CONFIG_HOME=$XDG_CONFIG_HOME$(tput sgr 0)"
> +    fi
> +  '';
> +in
> +buildGoPackage rec {
> +  pname = "nvidia-container-runtime";
> +  version = "3.4.0";
> +  src = fetchFromGitHub {

```suggestion
  version = "3.4.0";

  src = fetchFromGitHub {
```
