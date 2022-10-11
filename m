From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] guake: 3.6.3 -> 3.9.0
Date: Tue, 11 Oct 2022 00:25:49 +0000
Message-ID: <195210.rc991719096@nixpkgs.nixlore.dev>
In-Reply-To: <195210.patch.1441c7930e6b@nixpkgs.nixlore.dev>
References: <195210@nixpkgs.nixlore.dev> <195210.patch.1441c7930e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195210#discussion_r991719096
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/guake/default.nix b/pkgs/applications/terminal-emulators/guake/default.nix
> @@ -55,12 +55,15 @@ python3.pkgs.buildPythonApplication rec {
>      pycairo
>      pygobject3
>      setuptools

Pbr and setuptools can probably be removed.
