From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCIUtils out of date pci.ids
Date: Sun, 14 Feb 2021 15:46:12 +0000
Message-ID: <112644.c778795976@nixpkgs.nixlore.dev>
In-Reply-To: <112644@nixpkgs.nixlore.dev>
References: <112644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112644#issuecomment-778795976
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to make lspci depend on hwdata and then use `pci.ids` from hwdata? cc'ing @vcunat (who is listed as shadow maintainer of pciutils)
