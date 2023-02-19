From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelpulse2: init at 1.0.5
Date: Sun, 19 Feb 2023 20:50:31 +0000
Message-ID: <217223.rc1111319595@nixpkgs.nixlore.dev>
In-Reply-To: <217223.patch.b27b253d7e00@nixpkgs.nixlore.dev>
References: <217223@nixpkgs.nixlore.dev> <217223.patch.b27b253d7e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217223#discussion_r1111319595
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/pixelpulse2/default.nix b/pkgs/applications/science/electronics/pixelpulse2/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "pixelpulse2";
> +  version = "1.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "analogdevicesinc";
> +    repo = "pixelpulse2";
> +    rev = "ea6a794a23dc42266f0ef863f5c71fcea9d30844"; # 1.0.5, conflicts with branch name

```suggestion
    rev = "refs/tags/v${version}";
```
