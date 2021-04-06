From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macs2: init at 2.2.6
Date: Tue, 06 Apr 2021 10:01:43 +0000
Message-ID: <118610.rc607713595@nixpkgs.nixlore.dev>
In-Reply-To: <118610@nixpkgs.nixlore.dev>
References: <118610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118610#discussion_r607713595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/macs2/default.nix b/pkgs/applications/science/biology/macs2/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, python3, fetchurl }:
> +
> +python3.pkgs.buildPythonPackage rec {
> +    pname = "macs2";
> +    version = "2.2.6";
> +
> +    src = fetchurl {
> +      url = https://files.pythonhosted.org/packages/21/0f/972b44c84d85e37d816beae88aa5ddad606bd757630d77dc2f558900a6ce/MACS2-2.2.6.tar.gz";

```suggestion
      url = "https://files.pythonhosted.org/packages/21/0f/972b44c84d85e37d816beae88aa5ddad606bd757630d77dc2f558900a6ce/MACS2-2.2.6.tar.gz";
```
