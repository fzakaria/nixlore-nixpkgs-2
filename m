From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [KDE] KIO/KApplicationTrader never seems to remember default?
Date: Thu, 21 Oct 2021 19:44:15 +0000
Message-ID: <104932.c948948030@nixpkgs.nixlore.dev>
In-Reply-To: <104932@nixpkgs.nixlore.dev>
References: <104932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104932#issuecomment-948948030
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm.. I believe I have the same issue with `nextcloud-client` and `gtkwave`, which I both installed via `nix-env`. 
I (sometimes) get the following printout when running `xdg-open` (which is pretty annoying):
```
~> xdg-open .
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-fst"
kf.service.sycoca: Service type not found: "application/vnd.nextcloud"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-evcd"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-vzt"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-gtkw"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-vcd"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-ghw"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-lxt2"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-lx2"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-lxt"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-ae2"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-aet"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-fst"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-vzt"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-evcd"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-gtkw"
kf.service.sycoca: Service type not found: "application/vnd.nextcloud"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-vcd"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-ghw"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-lx2"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-lxt2"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-lxt"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-ae2"
kf.service.sycoca: Service type not found: "application/vnd.gtkwave-aet"
...
```

I can also not get KDE to remember a default application nor add any (default) applications with the help of the KDE System Settings.

While they do not appear in  `/run/current-system/sw/share/mime/`, they can be found in `/home/user/.nix-profile/share/mime/packages`.

Not quite sure how to solve this yet. Will definitely try to look more into it, though.


### Metadata
I am on an updated NixOs 21.05
