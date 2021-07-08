From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engauge-digitizer: init at 12.1
Date: Thu, 08 Jul 2021 22:38:09 +0000
Message-ID: <129664.rc666560543@nixpkgs.nixlore.dev>
In-Reply-To: <129664.patch.5c4d869adaa6@nixpkgs.nixlore.dev>
References: <129664@nixpkgs.nixlore.dev> <129664.patch.5c4d869adaa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129664#discussion_r666560543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/engauge-digitizer/default.nix b/pkgs/applications/science/math/engauge-digitizer/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "12gflxqaa4w6vifwpaqwl0l3f9qq5pbrh45s1rpc584nmr0897a7";
> +  };
> +
> +  nativeBuildInputs = with libsForQt5; [ qmake wrapQtAppsHook ];
> +
> +  buildInputs = with libsForQt5; [

```suggestion
  nativeBuildInputs = [ qmake wrapQtAppsHook ];

  buildInputs = [
```
Please list the required package in inputs.
