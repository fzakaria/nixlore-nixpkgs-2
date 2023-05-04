From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmove: init at 1.2
Date: Thu, 04 May 2023 14:10:00 +0000
Message-ID: <229453.rc1185077930@nixpkgs.nixlore.dev>
In-Reply-To: <229453.patch.9839666856f3@nixpkgs.nixlore.dev>
References: <229453@nixpkgs.nixlore.dev> <229453.patch.9839666856f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229453#discussion_r1185077930
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/proxmove/default.nix b/pkgs/tools/admin/proxmove/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  installCheckPhase = ''
> +    $out/bin/${pname} --version
> +  '';
> +
> +  meta = with lib; {
> +    description = "The Proxmox VM migrator: migrates VMs between different Proxmox VE clusters";
> +    homepage = "https://github.com/ossobv/proxmove";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
