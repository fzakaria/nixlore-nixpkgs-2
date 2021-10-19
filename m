From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: unpin frozendict
Date: Tue, 19 Oct 2021 08:17:31 +0000
Message-ID: <139816.rc731609140@nixpkgs.nixlore.dev>
In-Reply-To: <139816@nixpkgs.nixlore.dev>
References: <139816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139816#discussion_r731609140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frozendict/default.nix b/pkgs/development/python-modules/frozendict/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "frozendict";
> -  version = "2.0.5";  # 2.0.6 breaks canonicaljson
> +  version = "2.0.6";  # 2.0.6 breaks canonicaljson

```suggestion
  version = "2.0.6";
```
