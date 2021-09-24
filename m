From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissat: init at 2.0.1
Date: Fri, 24 Sep 2021 13:57:59 +0000
Message-ID: <139294.rc715636869@nixpkgs.nixlore.dev>
In-Reply-To: <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
References: <139294@nixpkgs.nixlore.dev> <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139294#discussion_r715636869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/kissat/default.nix b/pkgs/applications/science/logic/kissat/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "kissat";
> +  version = "2.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "arminbiere";
> +    repo = "kissat";
> +    rev = "abfa45fb782fa3b7c6e2eb6b939febe74d7270b7";

```suggestion
    # https://github.com/arminbiere/kissat/issues/18
    rev = "abfa45fb782fa3b7c6e2eb6b939febe74d7270b7";
```
