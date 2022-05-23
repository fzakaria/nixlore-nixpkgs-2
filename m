From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] promise_jsoo: init at 0.3.1
Date: Mon, 23 May 2022 20:16:50 +0000
Message-ID: <172194.rc879832682@nixpkgs.nixlore.dev>
In-Reply-To: <172194.patch.2a7df3905c4a@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev> <172194.patch.2a7df3905c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194#discussion_r879832682
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +let
> +  owner = "mnxn";
> +in
> +buildDunePackage rec {
> +  pname = "promise_jsoo";
> +  version = "0.3.1";
> +  minimumOCamlVersion = "4.02";
> +  useDune2 = lib.versionAtLeast ocaml.version "4.08";

```suggestion
```
