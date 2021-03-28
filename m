From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: init at 1.3.6
Date: Sun, 28 Mar 2021 22:06:47 +0000
Message-ID: <117893.rc602939594@nixpkgs.nixlore.dev>
In-Reply-To: <117893.patch.f46c4f512403@nixpkgs.nixlore.dev>
References: <117893@nixpkgs.nixlore.dev> <117893.patch.f46c4f512403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117893#discussion_r602939594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -0,0 +1,52 @@
> [...]
> +buildGoModule rec {
> +  pname = "opensnitchd";
> +  version = "1.3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "evilsocket";
> +    repo = "opensnitch";
> +    rev = "tags/v${version}";

```suggestion
    rev = "v${version}";
```
