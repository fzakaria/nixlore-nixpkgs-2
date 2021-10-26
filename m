From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdzk: init at 0.4.2
Date: Tue, 26 Oct 2021 19:15:33 +0000
Message-ID: <143033.rc736845723@nixpkgs.nixlore.dev>
In-Reply-To: <143033.patch.42efb2d484a2@nixpkgs.nixlore.dev>
References: <143033@nixpkgs.nixlore.dev> <143033.patch.42efb2d484a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143033#discussion_r736845723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mdzk/default.nix b/pkgs/applications/misc/mdzk/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "mdzk";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mdzk-rs";
> +    repo = "mdzk";
> +    rev = "${version}";

```suggestion
    rev = version;
```
