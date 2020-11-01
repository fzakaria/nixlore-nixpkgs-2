From: "RonanMacF" <RonanMacF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update tmux-resurrect and tmux-continuum
Date: Sun, 01 Nov 2020 14:08:22 +0000
Message-ID: <101971.c720094205@nixpkgs.nixlore.dev>
In-Reply-To: <101971@nixpkgs.nixlore.dev>
References: <101971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101971#issuecomment-720094205
X-GitHub-Login: RonanMacF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is looking better everyday @RonanMacF. Today we need to fix the `sha256` for both plugins are they are invalid.
> 
> ```
> hash mismatch in fixed-output derivation '/nix/store/68jp895j4yxw94jyj0hvbvbv41qs9w59-source':
>   wanted: sha256:1z4zx15y0lbkrjapzszg8mhb86i5p3ark71vsl3a3pwb7cx8c3fa
>   got:    sha256:1glwa89bv2r92qz579a49prk3jf612cpd5hw46j4wfb35xhnj3ab
> hash mismatch in fixed-output derivation '/nix/store/a75px1hp4y1h3aagcw0c03s9grjkamd9-source':
>   wanted: sha256:1bh59axhk7ixvdbl676haw5zp697m3008381hj9zv0c9snyffphf
>   got:    sha256:0a96drkx1kpadkbxabcnvb542p75xdh2dbizvlq2lac5ldpb4hmx
> cannot build derivation '/nix/store/s3cij2kdl179c9267i2h7x2vlpayqkh1-tmuxplugin-resurrect-unstable-2020-09-18.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/kp0mi5kcjmcnlbcw87qdsba2xaplv2hg-tmuxplugin-continuum-unstable-2020-10-16.drv': 2 dependencies couldn't be built
> cannot build derivation '/nix/store/bgjqi89dmsq1ziki41av5njzgsk4ny9f-env.drv': 2 dependencies couldn't be built
> [0 built (2 failed)]
> error: build of '/nix/store/bgjqi89dmsq1ziki41av5njzgsk4ny9f-env.drv' failed
> https://github.com/NixOS/nixpkgs/pull/101971
> 2 packages failed to build:
> tmuxPlugins.continuum tmuxPlugins.resurrect
> ```
> 
> You can obtain the `sha256` for GitHub repos with the following command:
> 
> ```shell
> nix-shell -p nix-prefetch-github --command 'nix-prefetch-github tmux-plugins tmux-continuum --rev 26eb5ffce0b559d682b9f98c8d4b6c370ecb639b'
> ```
> 
> I would also encourage you review the PR locally with `nix-review pr 101971`

All done, sha update and have posted the result of nix-review.
