From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.aws: 2.65.0 -> 3.16.0
Date: Mon, 23 Nov 2020 08:29:21 +0000
Message-ID: <104656.c732008562@nixpkgs.nixlore.dev>
In-Reply-To: <104656@nixpkgs.nixlore.dev>
References: <104656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104656#issuecomment-732008562
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
❯ nix-shell -I nixpkgs=$HOME/Sources/GitHub/nixpkgs -p 'terraform_0_13.withPlugins (p: with p; [aws])' --command "terraform init"
these derivations will be built:
  /nix/store/jkmkhxwdbcqvlh91vgn76ml86sz1qjn6-terraform-provider-aws-3.16.0.drv
  /nix/store/w7mnys5gbn4f2pblaymsqwpr847rngq6-shim.drv
  /nix/store/rygs3mgrx2sfs5xd2jl62h7n9z1dwzzg-terraform-0.13.5.drv
building '/nix/store/jkmkhxwdbcqvlh91vgn76ml86sz1qjn6-terraform-provider-aws-3.16.0.drv'...
unpacking sources
unpacking source archive /nix/store/6klyv14qz91l6p67q8z0wnzp4akvd5hb-source
source root is source
patching sources
configuring
building
go/src/github.com/hashicorp/terraform-provider-aws/main.go:4:2: cannot find package "github.com/hashicorp/terraform-plugin-sdk/v2/plugin" in any of:
        /nix/store/3pcbw4b51xaggf2yp1fv6dmynp2ms49a-go-1.15.5/share/go/src/github.com/hashicorp/terraform-plugin-sdk/v2/plugin (from $GOROOT)
        /build/go/src/github.com/hashicorp/terraform-plugin-sdk/v2/plugin (from $GOPATH)
go/src/github.com/hashicorp/terraform-provider-aws/main.go:5:2: cannot find package "github.com/terraform-providers/terraform-provider-aws/aws" in any of:
        /nix/store/3pcbw4b51xaggf2yp1fv6dmynp2ms49a-go-1.15.5/share/go/src/github.com/terraform-providers/terraform-provider-aws/aws (from $GOROOT)
        /build/go/src/github.com/terraform-providers/terraform-provider-aws/aws (from $GOPATH)
builder for '/nix/store/jkmkhxwdbcqvlh91vgn76ml86sz1qjn6-terraform-provider-aws-3.16.0.drv' failed with exit code 1
cannot build derivation '/nix/store/w7mnys5gbn4f2pblaymsqwpr847rngq6-shim.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rygs3mgrx2sfs5xd2jl62h7n9z1dwzzg-terraform-0.13.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rygs3mgrx2sfs5xd2jl62h7n9z1dwzzg-terraform-0.13.5.drv' failed
```

figuring out..
