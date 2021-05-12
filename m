From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: init at 2.3.13
Date: Wed, 12 May 2021 21:20:08 +0000
Message-ID: <122754.rc631409590@nixpkgs.nixlore.dev>
In-Reply-To: <122754.patch.3eb8ad227817@nixpkgs.nixlore.dev>
References: <122754@nixpkgs.nixlore.dev> <122754.patch.3eb8ad227817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122754#discussion_r631409590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  aruco =
> +    import ./aruco.nix { inherit lib stdenv cmake fetchFromGitHub opencv4; };
> +
> +  # license.txt inside the zip file is MIT
> +  xplaneSdk = fetchzip {
> +    url =
> +      "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sample_templates/XPSDK303.zip";

```suggestion
    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sample_templates/XPSDK303.zip";
```
