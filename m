From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init/nutils
Date: Mon, 25 Apr 2022 13:23:30 +0000
Message-ID: <169716.rc857621701@nixpkgs.nixlore.dev>
In-Reply-To: <169716.patch.fae5f5aa902f@nixpkgs.nixlore.dev>
References: <169716@nixpkgs.nixlore.dev> <169716.patch.fae5f5aa902f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169716#discussion_r857621701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treelog/default.nix b/pkgs/development/python-modules/treelog/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "treelog";
> +  version = "1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256:0hnivz4p4llky6djxgcsr9r3j4vr46mkjvp0ksybhpx0fsnhdi81";

```suggestion
    sha256 = "0hnivz4p4llky6djxgcsr9r3j4vr46mkjvp0ksybhpx0fsnhdi81";
```
