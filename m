From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Wed, 07 Sep 2022 10:05:29 +0000
Message-ID: <188272.rc964647046@nixpkgs.nixlore.dev>
In-Reply-To: <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r964647046
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/install/install.go b/pkgs/build-support/go/gomod2nix/install/install.go
> @@ -0,0 +1,59 @@
> [...]
> +	"go/token"
> +	"io"
> +	"os"
> +	"os/exec"
> +	"strconv"
> +)
> +
> +const filename = "tools.go"

Is it actually enforced that the file is called `tools.go` or just that the build tag is `tools`?

https://marcofranssen.nl/manage-go-tools-via-go-modules

`// +build tools`

I can't really find any docs on this
