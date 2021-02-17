From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: Init at 2.6.0
Date: Wed, 17 Feb 2021 15:57:29 +0000
Message-ID: <113409.rc577731526@nixpkgs.nixlore.dev>
In-Reply-To: <113409.patch.dcc609c9b1dd@nixpkgs.nixlore.dev>
References: <113409@nixpkgs.nixlore.dev> <113409.patch.dcc609c9b1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113409#discussion_r577731526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/terraform/default.nix b/pkgs/misc/vscode-extensions/terraform/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  patches = [ ./fix-terraform-ls.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace out/extension.js --replace TERRAFORM-LS-PATH ${terraform-ls}/bin/terraform-ls
> +  '';
> +
> +  meta = with lib; { 
> +    license = licenses.mit;

```suggestion
  meta = with lib; {
    license = licenses.mit;
```
