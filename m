From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giph: init at 1.1.1
Date: Mon, 19 Apr 2021 15:37:32 +0000
Message-ID: <119871.rc615957576@nixpkgs.nixlore.dev>
In-Reply-To: <119871.patch.3ee493146d77@nixpkgs.nixlore.dev>
References: <119871@nixpkgs.nixlore.dev> <119871.patch.3ee493146d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119871#discussion_r615957576
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/giph/default.nix b/pkgs/applications/video/giph/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "giph";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "phisch";
> +    repo = "giph";

```suggestion
    repo = pname;
```
