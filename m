From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnschef: init at 0.4
Date: Sat, 24 Jul 2021 23:08:21 +0000
Message-ID: <131092.rc676055259@nixpkgs.nixlore.dev>
In-Reply-To: <131092.patch.9c3db2879202@nixpkgs.nixlore.dev>
References: <131092@nixpkgs.nixlore.dev> <131092.patch.9c3db2879202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131092#discussion_r676055259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnschef/default.nix b/pkgs/tools/networking/dnschef/default.nix
> @@ -0,0 +1,27 @@
> +{python3Packages, buildPythonApplication, fetchFromGitHub, dnslib, lib}:

```suggestion
{ python3Packages, buildPythonApplication, fetchFromGitHub, dnslib, lib }:
```
