From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubemq: init kubemq-community at 2.2.12 and kubemqctl at 3.5.1
Date: Fri, 11 Mar 2022 10:02:05 +0000
Message-ID: <163657.rc824563544@nixpkgs.nixlore.dev>
In-Reply-To: <163657.patch.e65da5e795e6@nixpkgs.nixlore.dev>
References: <163657@nixpkgs.nixlore.dev> <163657.patch.e65da5e795e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163657#discussion_r824563544
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubemqctl/default.nix b/pkgs/applications/networking/cluster/kubemqctl/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "sha256:0daqvd1y6b87xvnpdl2k0sa91zdmp48r0pgp6dvnb2l44ml8a4z0";
> +  };
> +
> +  LDFLAGS="-X main.version=${version}";
> +
> +  doCheck=false; # TODO tests are failing
> +
> +  vendorSha256 = "sha256:1agn6i7cnsb5igvvbjzlaa5fgssr5h7h25y440q44bk16jxk6s74";

```suggestion
  vendorSha256 = "1agn6i7cnsb5igvvbjzlaa5fgssr5h7h25y440q44bk16jxk6s74";
```
