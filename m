From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pykms: switch to maintained fork, fix PYTHONPATH, add test
Date: Sun, 26 Jun 2022 22:18:54 +0000
Message-ID: <179247.rc906877857@nixpkgs.nixlore.dev>
In-Reply-To: <179247.patch.7fcd31777a0e@nixpkgs.nixlore.dev>
References: <179247@nixpkgs.nixlore.dev> <179247.patch.7fcd31777a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179247#discussion_r906877857
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pykms/default.nix b/pkgs/tools/networking/pykms/default.nix
> @@ -84,6 +87,6 @@ pypkgs.buildPythonApplication rec {
>      description = "Windows KMS (Key Management Service) server written in Python";
>      homepage = "https://github.com/SystemRage/py-kms";

Update the homepage.
