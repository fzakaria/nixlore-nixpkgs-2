From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3-openvino: init at 2021.2
Date: Mon, 05 Apr 2021 21:05:34 +0000
Message-ID: <116114.rc607333588@nixpkgs.nixlore.dev>
In-Reply-To: <116114.patch.2d25c6fbf2d0@nixpkgs.nixlore.dev>
References: <116114@nixpkgs.nixlore.dev> <116114.patch.2d25c6fbf2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116114#discussion_r607333588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvino/default.nix b/pkgs/development/libraries/openvino/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +    # Link to OpenCL
> +    find $out -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
> +      addOpenGLRunpath "$lib"
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "OpenVINO™ Toolkit repository ";

```suggestion
    description = "OpenVINO™ Toolkit repository";
```
