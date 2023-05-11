From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] envoy: 1.23.1 -> 1.23.7
Date: Thu, 11 May 2023 20:59:32 +0000
Message-ID: <227879.c1544671991@nixpkgs.nixlore.dev>
In-Reply-To: <227879@nixpkgs.nixlore.dev>
References: <227879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227879#issuecomment-1544671991
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried to do a build with nixpkgs-review on x86_64 but I got a hash mismatch on the deps :/
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/5ywpcbwcg4ksl56p4m4w4xqfbg4qqha0-envoy-1.23.7-deps.tar.gz.drv':
>          specified: sha256-DHRzbJ0iIvIkakclcCmDNM1Hgpn37u6Ssy0QTIQsYWI=
>             got:    sha256-ASZTarIyFLM8v0L8BKBXib4skpDxn3xy4NkjvrUnmMk=
> error: 1 dependencies of derivation '/nix/store/89a3s4ra656431ayfldzxkvsiqrv3pyl-envoy-1.23.7.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/agm6d931hipmj95sp2gsa9988y2gsy02-pomerium-0.19.1.drv' failed to build
> error: 2 dependencies of derivation '/nix/store/xflfbhzmjy0lpa0b8svgp9k4s2nmgirv-review-shell.drv' failed to build
> ```

for me hash was `sha256-2uZgxvg60JUZeRinG0r9sZem9MEu7bkSQyDLYDpMNlE=` twice in a row
not sure how to debug unless I manage to get another hash.
Could be an option to use whatever hydra produces and depend on binary cache for reproducibility
