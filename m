From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: add darwin build
Date: Tue, 06 Apr 2021 01:03:56 +0000
Message-ID: <117217.rc607419776@nixpkgs.nixlore.dev>
In-Reply-To: <117217.rc598725082@nixpkgs.nixlore.dev>
References: <117217@nixpkgs.nixlore.dev> <117217.rc598725082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117217#discussion_r607419776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sshfs-fuse/common.nix b/pkgs/tools/filesystems/sshfs-fuse/common.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # TODO: "fusermount executable not setuid, and we are not root"
> +    # We should probably use a VM test instead
> +    python3 -m pytest test/
> +  '';
> +
> +  meta = with lib; {
> +    inherit platforms;
> +    inherit (src.meta) homepage;

Generally this just makes it really hard to go to the upstream site because in source you need to assemble the URL yourself.
