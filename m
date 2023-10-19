From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Thu, 19 Oct 2023 10:16:51 +0000
Message-ID: <225912.c1770508260@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1770508260
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge yeah, it looks like vfio/iommu has their own device nodes that are required: 

https://docs.kernel.org/driver-api/vfio.html#vfio-usage-example

I guess that usually PCI passthrough gets used by privileged users so the required system access isn't well documented
