From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Fri, 21 Oct 2022 21:55:46 +0000
Message-ID: <195371.rc1002210510@nixpkgs.nixlore.dev>
In-Reply-To: <195371.patch.4984ee8bbbc8@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.patch.4984ee8bbbc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r1002210510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/qtgreet/default.nix b/pkgs/applications/display-managers/greetd/qtgreet/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +stdenv.mkDerivation (finalAtrrs: {
> +  pname = "qtgreet";
> +  version = "unstable-2022-01-24"; # Couldn't get 1.0.0 to build
> +
> +  src = fetchFromGitLab {
> +    owner = "marcusbritanicus";
> +    repo = finalAtrrs.pname;

```suggestion
    repo = "qtgreet";
```
