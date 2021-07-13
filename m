From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fdroidserver: 1.1.9 -> 2.0.3
Date: Tue, 13 Jul 2021 23:51:41 +0000
Message-ID: <129931.rc669184109@nixpkgs.nixlore.dev>
In-Reply-To: <129931.patch.cc79de7c3fbb@nixpkgs.nixlore.dev>
References: <129931@nixpkgs.nixlore.dev> <129931.patch.cc79de7c3fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129931#discussion_r669184109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
> @@ -41,12 +41,12 @@ python.pkgs.buildPythonApplication rec {
>      paramiko
>      pillow
>      pyasn1
> -    pyasn1-modules

This is still required https://gitlab.com/fdroid/fdroidserver/-/blob/2.0.3/setup.py#L82
