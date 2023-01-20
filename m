From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Plasma 5.27
Date: Fri, 20 Jan 2023 13:48:42 +0000
Message-ID: <211767.rc1082556145@nixpkgs.nixlore.dev>
In-Reply-To: <211767.patch.131c8fa53272@nixpkgs.nixlore.dev>
References: <211767@nixpkgs.nixlore.dev> <211767.patch.131c8fa53272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211767#discussion_r1082556145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kuserfeedback/default.nix b/pkgs/development/libraries/kuserfeedback/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ extra-cmake-modules qttools ];
> +
> +  meta = with lib; {
> +    license = [ licenses.mit ];
> +    maintainers = [ maintainers.k900 ];
> +    description = ''
> +      Framework for collecting user feedback for apps via telemetry and surveys
> +    '';

```suggestion
    description = "Framework for collecting user feedback for apps via telemetry and surveys";
```
