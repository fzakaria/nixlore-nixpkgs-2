From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 17:22:31 +0000
Message-ID: <253711.rc1327987779@nixpkgs.nixlore.dev>
In-Reply-To: <253711.patch.be9536a65210@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.patch.be9536a65210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1327987779
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-xz/default.nix b/pkgs/development/python-modules/python-xz/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  pythonImportsCheck = [ "xz" ];
> +
> +  meta = with lib; {
> +    description = "Pure Python library for seeking within compressed xz files";
> +    homepage = "https://github.com/Rogdham/python-xz.git";

```suggestion
    homepage = "https://github.com/Rogdham/python-xz";
```
