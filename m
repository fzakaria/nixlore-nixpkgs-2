From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chispa: init at 0.8.3
Date: Thu, 17 Feb 2022 03:02:51 +0000
Message-ID: <160387.rc808630989@nixpkgs.nixlore.dev>
In-Reply-To: <160387.patch.38b4f512a510@nixpkgs.nixlore.dev>
References: <160387@nixpkgs.nixlore.dev> <160387.patch.38b4f512a510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160387#discussion_r808630989
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chispa/default.nix b/pkgs/development/python-modules/chispa/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "sha256-dKiBdJNnPAJQp4OPtUjBPMqZSLNCDhfQ6OwJyHtvTrw=";
> +  };
> +
> +  nativeBuildInputs = [ poetry ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/MrPowers/chispa";
> +    description = "PySpark test helper methods with beautiful error messages.";

There shouldn't be a dot at the end of this:
```suggestion
    description = "PySpark test helper methods with beautiful error messages";
```
Other than that, this lgtm :blush:
