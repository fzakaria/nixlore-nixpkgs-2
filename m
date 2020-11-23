From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph build broken in unstable
Date: Mon, 23 Nov 2020 18:35:20 +0000
Message-ID: <104047.c732348590@nixpkgs.nixlore.dev>
In-Reply-To: <104047@nixpkgs.nixlore.dev>
References: <104047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104047#issuecomment-732348590
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging is fixed:

```
[10:35:01] jon@nixos ~/projects/nixpkgs (fix-jaraco-pkgs)
$ nix-build -A ceph
/nix/store/8r5a0i155mjzsdhk6wgzxhps40kvncqy-ceph-15.2.5
[10:35:03] jon@nixos ~/projects/nixpkgs (fix-jaraco-pkgs)
```
should we close?
