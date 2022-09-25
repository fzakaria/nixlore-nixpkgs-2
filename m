From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-lint: 6.5.2 -> 6.7.0
Date: Sun, 25 Sep 2022 18:59:44 +0000
Message-ID: <192919.rc979444470@nixpkgs.nixlore.dev>
In-Reply-To: <192919.patch.0ea523cb3f0f@nixpkgs.nixlore.dev>
References: <192919@nixpkgs.nixlore.dev> <192919.patch.0ea523cb3f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192919#discussion_r979444470
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
> @@ -20,13 +22,13 @@
>  
>  buildPythonPackage rec {
>    pname = "ansible-lint";
> -  version = "6.4.0";
> +  version = "6.7.0";
>    format = "pyproject";
>    disabled = pythonOlder "3.6";

This is incidental, so from my point of view you don't have to address it in this PR, but I saw that, from 6.0.0 onwards, ansible-lint only formally supports Python versions 3.8 and greater (https://github.com/ansible/ansible-lint/pull/1850).
