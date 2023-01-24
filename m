From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add qtbase
Date: Tue, 24 Jan 2023 19:47:20 +0000
Message-ID: <212460.c1402502817@nixpkgs.nixlore.dev>
In-Reply-To: <212460@nixpkgs.nixlore.dev>
References: <212460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212460#issuecomment-1402502817
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand now, but even with your PR there are still X11 dependencies?
```
[nix-shell:~]$ nix path-info -r /nix/store/cqlxav1yhac52qi1zl7fa9rdfqv66v8a-murmur-1.4.287 | rg libX
/nix/store/7f02g62xlhy3mfkxw6001ymhl7scagkx-libXau-1.0.9
/nix/store/rznqgpcwdnwalg39g3ghb24xv5bcq206-libXdmcp-1.1.3
/nix/store/n9gpxija91il5a35fsrki4bmnsxz20kw-libX11-1.8.1
[…]
```
