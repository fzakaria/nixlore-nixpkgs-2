From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jupyter-server-proxy: init at 1.5.4
Date: Wed, 27 Jan 2021 06:06:29 +0000
Message-ID: <110907.rc565049886@nixpkgs.nixlore.dev>
In-Reply-To: <110907.patch.841f0fa1c4ae@nixpkgs.nixlore.dev>
References: <110907@nixpkgs.nixlore.dev> <110907.patch.841f0fa1c4ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110907#discussion_r565049886
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpervisor/default.nix b/pkgs/development/python-modules/simpervisor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  checkPhase = ''
> +    pytest --ignore tests/test_ready.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple async process supervisor";
> +    homepage = https://github.com/yuvipanda/simpervisor;

```suggestion
    homepage = "https://github.com/yuvipanda/simpervisor";
```
