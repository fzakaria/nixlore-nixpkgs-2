From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: 0.3.2 -> 0.3.3
Date: Thu, 12 May 2022 19:50:13 +0000
Message-ID: <172712.rc871754929@nixpkgs.nixlore.dev>
In-Reply-To: <172712.patch.975d83404184@nixpkgs.nixlore.dev>
References: <172712@nixpkgs.nixlore.dev> <172712.patch.975d83404184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172712#discussion_r871754929
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix b/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
> @@ -36,8 +36,8 @@ let
>      src = fetchFromGitHub {
>        owner = "clojupyter";
>        repo = "clojupyter";
> -      rev = "0.3.2";
> -      sha256 = "1wphc7h74qlm9bcv5f95qhq1rq9gmcm5hvjblb01vffx996vr6jz";
> +      rev = "0.3.3";

```suggestion
      rev = version;
```
