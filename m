From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] listmonk: init at 2.2.0
Date: Sat, 06 Aug 2022 17:39:59 +0000
Message-ID: <185320.rc939554918@nixpkgs.nixlore.dev>
In-Reply-To: <185320.patch.b6fcfe826ce8@nixpkgs.nixlore.dev>
References: <185320@nixpkgs.nixlore.dev> <185320.patch.b6fcfe826ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185320#discussion_r939554918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/listmonk/default.nix b/pkgs/servers/mail/listmonk/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ${stuffbin}/bin/stuffbin -a stuff -in $out/bin/listmonk -out $out/bin/listmonk "${mapping}"
> +  '';
> +in
> +buildGoModule rec {
> +  pname = "listmonk";
> +  version = import ./version.nix;
> +
> +  vendorSha256 = import ./vendor-hash.nix;

```suggestion
  version = "...";
```
Please fill that in instead of importing it.
