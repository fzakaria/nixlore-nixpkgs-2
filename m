From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wike: init at 1.5.6
Date: Sat, 11 Sep 2021 14:26:21 +0000
Message-ID: <137254.rc706619492@nixpkgs.nixlore.dev>
In-Reply-To: <137254.patch.7fad7281d86f@nixpkgs.nixlore.dev>
References: <137254@nixpkgs.nixlore.dev> <137254.patch.7fad7281d86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137254#discussion_r706619492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wike/default.nix b/pkgs/applications/misc/wike/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +in stdenv.mkDerivation rec {
> +  pname = "wike";
> +  version = "1.5.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "hugolabe";
> +    repo = "Wike";
> +    rev = "${version}";

```suggestion
    rev = version;
```
