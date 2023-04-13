From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gp-saml-gui: init at version 0.1
Date: Thu, 13 Apr 2023 13:24:45 +0000
Message-ID: <225888.rc1165518421@nixpkgs.nixlore.dev>
In-Reply-To: <225888.patch.106fdb05d9d9@nixpkgs.nixlore.dev>
References: <225888@nixpkgs.nixlore.dev> <225888.patch.106fdb05d9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225888#discussion_r1165518421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Interactively authenticate to GlobalProtect VPNs that require SAML";
> +    homepage = "https://github.com/dlenski/gp-saml-gui";
> +    license = licenses.gpl3Only;
> +    maintainers = [ maintainers.pallix ];
> +    platforms = platforms.unix;

```suggestion
```
default for buildPythonPackage
