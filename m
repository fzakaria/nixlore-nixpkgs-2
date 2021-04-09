From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macs2: init at 2.2.6
Date: Fri, 09 Apr 2021 00:35:17 +0000
Message-ID: <118610.rc610234815@nixpkgs.nixlore.dev>
In-Reply-To: <118610.patch.b7763a828730@nixpkgs.nixlore.dev>
References: <118610@nixpkgs.nixlore.dev> <118610.patch.b7763a828730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118610#discussion_r610234815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/MACS2/default.nix b/pkgs/applications/science/biology/MACS2/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +python3.pkgs.buildPythonPackage rec {
> +    pname = "MACS2";
> +    version = "2.2.7.1";
> +
> +    src = python3.pkgs.fetchPypi {
> +      inherit version;
> +      inherit pname;

```suggestion
      inherit pname version;
```
