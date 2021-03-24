From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-fish: init at 7+unstable=2021-03-03
Date: Wed, 24 Mar 2021 23:44:36 +0000
Message-ID: <117532.rc600945997@nixpkgs.nixlore.dev>
In-Reply-To: <117532.patch.224e516ccb02@nixpkgs.nixlore.dev>
References: <117532@nixpkgs.nixlore.dev> <117532.patch.224e516ccb02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117532#discussion_r600945997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/oh-my-fish/default.nix b/pkgs/shells/fish/oh-my-fish/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, gnused
> +, curl
> +, cacert
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "oh-my-fish";
> +  version = "2021-03-03";

```suggestion
  version = "unstable-2021-03-03";
```
