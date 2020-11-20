From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging] python3Packages.jaraco*: fix namespace issues, fix ceph
Date: Fri, 20 Nov 2020 22:26:00 +0000
Message-ID: <104405.c731438898@nixpkgs.nixlore.dev>
In-Reply-To: <104405@nixpkgs.nixlore.dev>
References: <104405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104405#issuecomment-731438898
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build ceph
```
[14:20:44] jon@nixos ~/projects/nixpkgs (fix-jaraco-pkgs)
$ nix-build -A ceph
/nix/store/hfm0nvysyp9am0c2fjxpfzpqjcd6bv1y-ceph-15.2.5
[14:20:47] jon@nixos ~/projects/nixpkgs (fix-jaraco-pkgs)
```
