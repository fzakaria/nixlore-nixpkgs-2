From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 0.1.1 -> 2021-07-01
Date: Thu, 15 Jul 2021 16:31:55 +0000
Message-ID: <129824.rc670629251@nixpkgs.nixlore.dev>
In-Reply-To: <129824.patch.3ebc45dcbcf9@nixpkgs.nixlore.dev>
References: <129824@nixpkgs.nixlore.dev> <129824.patch.3ebc45dcbcf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129824#discussion_r670629251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -1,29 +1,17 @@
> [...]
> -      });
> -    };
> -  };
> -in python.pkgs.buildPythonPackage rec {
> +python3.pkgs.buildPythonPackage rec {
>    pname = "mautrix-signal";
> -  version = "0.1.1";
> +  version = "2021-07-01";

```suggestion
  version = "unstable-2021-07-01";
```
