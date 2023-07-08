From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluetility: init at 1.5.1
Date: Sat, 08 Jul 2023 22:57:15 +0000
Message-ID: <242281.rc1257383547@nixpkgs.nixlore.dev>
In-Reply-To: <242281.r1520822733@nixpkgs.nixlore.dev>
References: <242281@nixpkgs.nixlore.dev> <242281.r1520822733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242281#discussion_r1257383547
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/bluetility/default.nix b/pkgs/tools/bluetooth/bluetility/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "bluetility";
> +  version = "1.5.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/jnross/Bluetility/releases/download/1.5.1/Bluetility.app.zip";
> +    hash = "sha256-Batnv06nXXxvUz+DlrH1MpeL4f5kNSPDH6Iqd/UiFbw=";
> +  };
> +  dontUnpack = true;

```suggestion

  dontUnpack = true;
```
