From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 0.114.3 -> 0.114.4, also: samsungtv and ipp integration init/update
Date: Fri, 28 Aug 2020 22:48:48 +0000
Message-ID: <96570.rc479564859@nixpkgs.nixlore.dev>
In-Reply-To: <96570.patch.77984779cbe5@nixpkgs.nixlore.dev>
References: <96570@nixpkgs.nixlore.dev> <96570.patch.77984779cbe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96570#discussion_r479564859
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/samsungctl/default.nix b/pkgs/development/python-modules/samsungctl/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildPythonPackage, fetchPypi
> +, websocket_client }:

```suggestion
, websocket_client
}:
```
