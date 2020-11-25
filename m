From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: add librsvg dependency
Date: Wed, 25 Nov 2020 15:54:09 +0000
Message-ID: <104855.c733792125@nixpkgs.nixlore.dev>
In-Reply-To: <104855@nixpkgs.nixlore.dev>
References: <104855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104855#issuecomment-733792125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104855` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- photoflow

  1 package failed to build:

- joplin

  9 packages built:

- imgproxy
- nip2
- python27Packages.pyvips
- python37Packages.pyvips
- python38Packages.pyvips
- rubyPackages.ruby-vips (rubyPackages_2_6.ruby-vips)
- rubyPackages_2_5.ruby-vips
- rubyPackages_2_7.ruby-vips
- vips

joplin:
```
hash mismatch in fixed-output derivation '/nix/store/s3m0az7br2yfnpc45rzf8n0kajj7ii6j-node-emoji-9fa01ea':                                                                                    wanted: sha256:18yqfrjiwxkc19v7h419aj2g351pxbapb41na30qg5m45154568l                                                                                                                         got:    sha256:01k421l356bgnydlwrvzlnqrkdygq1fscjiwpmyw6l2i83650j92                                                                                                                       hash mismatch in fixed-output derivation '/nix/store/8hpdg4spzsjbhclgh11gvfvsvd8cvz68-uslug-ba2834d':                                                                                         wanted: sha256:0n82ps8l1qj22nyqhkhpblfap04j4sz7ai654drs0li0mhzl2r4z                                                                                                                         got:    sha256:12847zhxnv3p3nnxcywg81qdhpaj1p58jgxsips0mym8aqj1fg72                                                                                                                       cannot build derivation '/nix/store/wm2j3mla7mxw58zxk5vxlivf9b18hgq0-node_joplin-1.4.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2pgv1f8kybnsg88siscjyqlmlcbc4w0n-env.drv': 1 dependencies couldn't be built
```
