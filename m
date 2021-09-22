From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: add updateScript
Date: Wed, 22 Sep 2021 19:21:15 +0000
Message-ID: <138547.rc714241331@nixpkgs.nixlore.dev>
In-Reply-To: <138547.patch.dcf423809de5@nixpkgs.nixlore.dev>
References: <138547@nixpkgs.nixlore.dev> <138547.patch.dcf423809de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138547#discussion_r714241331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -28,7 +30,7 @@ buildPythonApplication rec {
>      owner = "linode";
>      repo = pname;
>      rev = version;
> -    sha256 = "08j7j9fpxh08vkczjqahb8r55bwks8p3ykrv6a2kfi309629nm96";
> +    sha256 = sha256;

```suggestion
    inherit sha256;
```
