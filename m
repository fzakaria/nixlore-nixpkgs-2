From: "brittonr" <brittonr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumiPackages.pulumi-aws: init at 6.55.0
Date: Fri, 10 Nov 2023 01:08:00 +0000
Message-ID: <257329.c1804918171@nixpkgs.nixlore.dev>
In-Reply-To: <257329@nixpkgs.nixlore.dev>
References: <257329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257329#issuecomment-1804918171
X-GitHub-Login: brittonr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tie after I had this working initially,  I'm now running into this error. Any idea why I would be getting this? I looked into it and I can't find a change in that repo that would cause the change necessarily, but I'm not very familiar with Go.
My repo that I'm pulling from is [here](https://github.com/BrittonR/nixpkgs)
```       last 10 log lines:
       > go: downloading github.com/hashicorp/go-secure-stdlib/mlock v0.1.2
       > go: downloading github.com/armon/go-metrics v0.4.0
       > go: downloading github.com/hashicorp/golang-lru v0.5.4
       > go: downloading github.com/golang/snappy v0.0.4
       > go: downloading github.com/pierrec/lz4 v2.6.1+incompatible
       > go: downloading github.com/ryanuber/go-glob v1.0.0
       > go: downloading github.com/hashicorp/go-immutable-radix v1.3.1
       > go: github.com/pulumi/pulumi-aws/provider/v6 imports
       >       github.com/hashicorp/terraform-provider-aws/shim: no required module provides package github.com/hashicorp/terraform-provider-aws/shim; to add it:
       >     go get github.com/hashicorp/terraform-provider-aws/shim ```
