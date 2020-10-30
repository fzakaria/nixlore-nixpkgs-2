From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add step-ca 0.15.5
Date: Fri, 30 Oct 2020 18:16:36 +0000
Message-ID: <102131.rc515294227@nixpkgs.nixlore.dev>
In-Reply-To: <102131.patch.607f82b1838f@nixpkgs.nixlore.dev>
References: <102131@nixpkgs.nixlore.dev> <102131.patch.607f82b1838f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102131#discussion_r515294227
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
> @@ -16,10 +16,11 @@ buildGoPackage rec {
>    goDeps = ./deps.nix;
>  
>    meta = with lib; {
> -    description = "A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";
> +    description = "A private certificate authority (X.509 & SSH) & ACME server";
> +    longDescription = "A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management, so you can use TLS everywhere & SSO for SSH";

You can break the line and use `''`
```nix
longDescription = ''
  A private certificate authority (X.509 & SSH) & ACME server for secure automated certificate management,
  so you can use TLS everywhere & SSO for SSH
'';
```
