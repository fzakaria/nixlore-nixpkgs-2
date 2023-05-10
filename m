From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Gaupol application
Date: Wed, 10 May 2023 11:20:05 +0000
Message-ID: <229802.rc1189760385@nixpkgs.nixlore.dev>
In-Reply-To: <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
References: <229802@nixpkgs.nixlore.dev> <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229802#discussion_r1189760385
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gaupol/default.nix b/pkgs/applications/video/gaupol/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +in python.pkgs.buildPythonApplication rec {
> +  pname = "gaupol";
> +  version = "1.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "otsaloma";
> +    repo = "gaupol";
> +    rev = "51ae5c96e25fef795f29df0684f9c00e615e74e7";

```suggestion
    rev = version;
```
