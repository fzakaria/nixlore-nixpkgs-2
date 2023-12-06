From: "fervulp" <fervulp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware segmentation fault
Date: Wed, 06 Dec 2023 18:24:24 +0000
Message-ID: <175570.c1843443400@nixpkgs.nixlore.dev>
In-Reply-To: <175570@nixpkgs.nixlore.dev>
References: <175570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175570#issuecomment-1843443400
X-GitHub-Login: fervulp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vmware-workstation не может быть установлен как отдельный пакет из-за жестко закодированных путей, попробуйте параметр [virtualisation.vmware.host.enable](https://search.nixos.org/options?channel=22.05&from=0&size=50&sort=relevance&type=packages&query=vmware)
> 
> lddtree отобразил 5 отсутствующих библиотек для меня тоже, ldd работал нормально и отображал все они правильно скомпонованными, что-то, вероятно, не так с lddtree
> 
> P.S. вылетает из-за проверки пути, можно проверить с помощью `vmware-zenity``/etc/vmware``strace`

I use Fedora 39, `virtualisation.vmware.host.enable` doen't help me.
