From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jupyter-server-proxy: init at 1.5.4
Date: Wed, 27 Jan 2021 06:04:09 +0000
Message-ID: <110907.rc565049140@nixpkgs.nixlore.dev>
In-Reply-To: <110907.patch.f27edf057845@nixpkgs.nixlore.dev>
References: <110907@nixpkgs.nixlore.dev> <110907.patch.f27edf057845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110907#discussion_r565049140
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-server-proxy/default.nix b/pkgs/development/python-modules/jupyter-server-proxy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  # tests require network
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Jupyter server extension to supervise and proxy web services";
> +    homepage = https://github.com/jupyterhub/jupyter-server-proxy;

rfc 43
```suggestion
    homepage = "https://github.com/jupyterhub/jupyter-server-proxy";
```
