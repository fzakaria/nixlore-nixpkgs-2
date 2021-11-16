From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] datree: init at 0.13.4
Date: Tue, 16 Nov 2021 17:44:18 +0000
Message-ID: <140473.rc750519367@nixpkgs.nixlore.dev>
In-Reply-To: <140473.patch.f238222f1bf4@nixpkgs.nixlore.dev>
References: <140473@nixpkgs.nixlore.dev> <140473.patch.f238222f1bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140473#discussion_r750519367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/datree/default.nix b/pkgs/development/tools/datree/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildGoModule rec {
> +  pname = "datree";
> +  version = "0.13.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "datreeio";
> +    repo = "datree";
> +    rev = "${version}";

```suggestion
    rev = version;
```
