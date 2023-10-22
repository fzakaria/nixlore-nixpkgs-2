From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.jupyterlab: add meta.mainProgram
Date: Sun, 22 Oct 2023 19:27:48 +0000
Message-ID: <260162.r1691480943@nixpkgs.nixlore.dev>
In-Reply-To: <260162@nixpkgs.nixlore.dev>
References: <260162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260162#pullrequestreview-1691480943
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
nix run github:doronbehar/nixpkgs/pkg/jupyter-misc#python3.pkgs.jupyterlab
```

Works perfectly :+1:

```
nix run nixpkgs#python3.pkgs.jupyterlab
```
Fails:

```
error: unable to execute '/nix/store/74xjyzmc9p0xma3xvns3fyxvs8nm4wbc-python3.10-jupyterlab-4.0.3/bin/jupyterlab': No such file or directory
```

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
