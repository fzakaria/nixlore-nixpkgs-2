From: "nrdsp" <nrdsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alsamixer broken in nixos-unstable
Date: Mon, 31 Jan 2022 19:52:40 +0000
Message-ID: <157442.c1026149190@nixpkgs.nixlore.dev>
In-Reply-To: <157442@nixpkgs.nixlore.dev>
References: <157442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157442#issuecomment-1026149190
X-GitHub-Login: nrdsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the exact same issue, on the 5.10.94 kernel:

    ~ » nix-shell -p nix-info --run "nix-info -m"
    this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
      /nix/store/fwjba5s3bxmm68m19rks3gv5fajz6d37-bash-interactive-5.1-p12-dev
    copying path '/nix/store/fwjba5s3bxmm68m19rks3gv5fajz6d37-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
      - system: `"x86_64-linux"`
      - host os: `Linux 5.10.94, NixOS, 22.05 (Quokka)`
      - multi-user?: `yes`
      - sandbox: `yes`
      - version: `nix-env (Nix) 2.5.1`
      - channels(****): `"home-manager"`
      - channels(root): `"nixos-22.05pre349234.945ec499041"`
      - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
