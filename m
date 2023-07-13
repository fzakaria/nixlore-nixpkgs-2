From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloodhound-py: init at 1.6.1
Date: Thu, 13 Jul 2023 12:57:34 +0000
Message-ID: <241851.rc1262521252@nixpkgs.nixlore.dev>
In-Reply-To: <241851.patch.adb14254a276@nixpkgs.nixlore.dev>
References: <241851@nixpkgs.nixlore.dev> <241851.patch.adb14254a276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241851#discussion_r1262521252
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bloodhound-py/default.nix b/pkgs/tools/security/bloodhound-py/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, fetchFromGitHub
> +, python3
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "bloodhound-py";
> +  version = "1.0.1";

The author hasn't tagged it on the VCS, but they have released 1.6.1.
1.0.1 is an older version, over three years ago.
