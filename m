From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Fri, 21 Oct 2022 21:56:16 +0000
Message-ID: <195371.rc1002210753@nixpkgs.nixlore.dev>
In-Reply-To: <195371.patch.d278b7be6185@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.patch.d278b7be6185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r1002210753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayqt/default.nix b/pkgs/development/libraries/wayqt/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +stdenv.mkDerivation (finalAtrrs: {
> +  pname = "wayqt";
> +  version = "unstable-2022-09-27";
> +
> +  src = fetchFromGitLab {
> +    owner = "desktop-frameworks";
> +    repo = finalAtrrs.pname;

```suggestion
    repo = "wayqt";
```
same here
