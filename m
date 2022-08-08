From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hysteria: init at 1.1.0
Date: Mon, 08 Aug 2022 20:54:43 +0000
Message-ID: <184591.rc940655743@nixpkgs.nixlore.dev>
In-Reply-To: <184591.rc940636709@nixpkgs.nixlore.dev>
References: <184591@nixpkgs.nixlore.dev> <184591.rc940636709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184591#discussion_r940655743
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "hysteria";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "HyNetwork";
> +    repo = "${pname}";

```nix
  pname = "hysteria";
  version = "1.1.0";

  src = fetchFromGitHub {
    owner = "HyNetwork";
    repo = "hysteria";
    rev = "v${version}";
    sha256 = "sha256-V+umf7+qRANSNsMrU1Vij3ni6ayq/d41xSy3o+7sEHQ=";
  };
```
Is this the correct modification?
