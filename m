From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware segmentation fault
Date: Tue, 31 May 2022 08:58:51 +0000
Message-ID: <175570.c1141864856@nixpkgs.nixlore.dev>
In-Reply-To: <175570@nixpkgs.nixlore.dev>
References: <175570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175570#issuecomment-1141864856
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@halturin vmware-workstation can't be installed as separate package due to it's relience hardcoded paths, try [virtualisation.vmware.host.enable](https://search.nixos.org/options?channel=22.05&from=0&size=50&sort=relevance&type=packages&query=vmware) option

@trofi lddtree displayed 5 missing libraries for me too, ldd worked fine and displayed all of them properly linked, something is probably wrong with lddtree

P.S. `vmware-zenity` crashes due to check for `/etc/vmware` path, can be checked with `strace`
