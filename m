From: "ifd3f" <ifd3f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Thu, 07 Apr 2022 14:49:23 +0000
Message-ID: <166858.rc845228971@nixpkgs.nixlore.dev>
In-Reply-To: <166858.rc845007821@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev> <166858.rc845007821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r845228971
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/lxd.nix b/pkgs/tools/admin/lxd/lxd.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  postInstall = ''
> +    installShellCompletion --bash --name lxd go/src/github.com/lxc/lxd/scripts/bash/lxd-client
> +  '';
> +
> +  nativeBuildInputs = [ installShellFiles pkg-config ];
> +  buildInputs = [ lxc acl libcap dqlite.dev raft-canonical.dev
> +                  sqlite-replication udev.dev ];

I haven't, but I could.
