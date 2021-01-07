From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sh/bash dependency to fix 'missing sh in PATH' error
Date: Thu, 07 Jan 2021 15:20:51 +0000
Message-ID: <108668.rc553393839@nixpkgs.nixlore.dev>
In-Reply-To: <108668.patch.b78ec6015784@nixpkgs.nixlore.dev>
References: <108668@nixpkgs.nixlore.dev> <108668.patch.b78ec6015784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108668#discussion_r553393839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sparkleshare/default.nix b/pkgs/applications/version-management/sparkleshare/default.nix
> @@ -1,5 +1,6 @@
>  {
>    appindicator-sharp,
> +  bash

```suggestion
  bash,
```
