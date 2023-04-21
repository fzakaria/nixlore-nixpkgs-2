From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Fri, 21 Apr 2023 20:23:39 +0000
Message-ID: <223712.rc1174135883@nixpkgs.nixlore.dev>
In-Reply-To: <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev> <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#discussion_r1174135883
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/pyrosimple/default.nix b/pkgs/applications/networking/p2p/pyrosimple/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +, python-daemon
> +, importlib-resources
> +, parsimonious
> +, prometheus-client
> +, prompt-toolkit
> +, requests
> +, shtab
> +, withInotify ? stdenv.isLinux

```suggestion
, inotify
, withInotify ? stdenv.isLinux
```
