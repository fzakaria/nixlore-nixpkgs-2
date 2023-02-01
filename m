From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: init at 3.1.0
Date: Wed, 01 Feb 2023 00:33:42 +0000
Message-ID: <210180.rc1092628294@nixpkgs.nixlore.dev>
In-Reply-To: <210180.patch.a0577faf056d@nixpkgs.nixlore.dev>
References: <210180@nixpkgs.nixlore.dev> <210180.patch.a0577faf056d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210180#discussion_r1092628294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eduvpn-client/default.nix b/pkgs/development/python-modules/eduvpn-client/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  meta = with lib; {
> +    changelog = "https://raw.githubusercontent.com/eduvpn/python-eduvpn-client/${version}/CHANGES.md";
> +    description = "Linux client and Python client API for eduVPN";
> +    homepage = "https://eduvpn.org";
> +    license = licenses.gpl3;
> +    longDescription = ''
> +      This is the GNU/Linux desktop client for eduVPN. It also is a Python client API.
> +    '';

```suggestion
```
we don't need to set longDescription if it does not add information.
