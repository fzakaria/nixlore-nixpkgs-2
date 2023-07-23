From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: go-modules -> goModules
Date: Sun, 23 Jul 2023 11:51:54 +0000
Message-ID: <242905.c1646820126@nixpkgs.nixlore.dev>
In-Reply-To: <242905@nixpkgs.nixlore.dev>
References: <242905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242905#issuecomment-1646820126
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are various go packages that broke due to this merge.  (They build again when I revert this merge.  I'm looking at `staging-next` branch.)   For example, `k2tf` or `kuma-cp`.  For more it's possible to look at https://hydra.nixos.org/eval/1797817?compare=1797813#tabs-now-fail

/cc PR  #244111

EDIT: more packages I've noticed regressing because of this: goofys, tinygo
