From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ocamlPackages.resto: init at 0.6.1
Date: Sun, 11 Jul 2021 08:47:57 +0000
Message-ID: <129522.rc667446422@nixpkgs.nixlore.dev>
In-Reply-To: <129522.patch.e141abc53070@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev> <129522.patch.e141abc53070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522#discussion_r667446422
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/resto/cohttp-client.nix b/pkgs/development/ocaml-modules/resto/cohttp-client.nix
> @@ -0,0 +1,30 @@
> [...]
> +, resto-cohttp
> +, resto-cohttp-self-serving-client
> +, resto-cohttp-server
> +, ezresto-directory
> +, uri
> +, cohttp-lwt
> +, lwt
> +}:

```suggestion
{ buildDunePackage
, resto
, resto-cohttp
, uri
, cohttp-lwt
, lwt
}:
```
