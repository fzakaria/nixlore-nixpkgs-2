From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Mon, 03 Jan 2022 16:19:44 +0000
Message-ID: <153255.rc777573552@nixpkgs.nixlore.dev>
In-Reply-To: <153255.patch.a5c033507c5f@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev> <153255.patch.a5c033507c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r777573552
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmapy/default.nix b/pkgs/development/python-modules/cmapy/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-y1KmswV8SaFG+wlkuDAvL7fWHf5q5t4amLY2qs6AUlU=";
> +  };
> +  propagatedBuildInputs = [ matplotlib opencv4 numpy ];
> +  meta = with lib;{
> +    homepage="https://gitlab.com/cvejarano-oss/cmapy";
> +    license = licenses.mit;
> +    description = "Use Matplotlib colormaps with OpenCV in Python";

Please add yourself as a maintainer when adding a new package.

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages
