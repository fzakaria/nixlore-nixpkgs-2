From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 0.114.3 -> 0.114.4, also: samsungtv and ipp integration init/update
Date: Fri, 28 Aug 2020 22:48:42 +0000
Message-ID: <96570.rc479564842@nixpkgs.nixlore.dev>
In-Reply-To: <96570.patch.b86772a8265d@nixpkgs.nixlore.dev>
References: <96570@nixpkgs.nixlore.dev> <96570.patch.b86772a8265d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96570#discussion_r479564842
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/samsungtvws/default.nix b/pkgs/development/python-modules/samsungtvws/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, buildPythonPackage, fetchPypi, isPy27
> +, requests
> +, websocket_client }:

for diffs, nit
```suggestion
, websocket_client
}:
```
