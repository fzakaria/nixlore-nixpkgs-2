From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dra-cla: init at 2023-03-10
Date: Tue, 02 May 2023 17:32:48 +0000
Message-ID: <229504.c1531873463@nixpkgs.nixlore.dev>
In-Reply-To: <229504@nixpkgs.nixlore.dev>
References: <229504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229504#issuecomment-1531873463
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have built this with these commands, and it worked as expected:
```
 cd pkgs/applications/video/dra-cla/
 nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
```
Or also worked when i added callPackage in `pkgs/top-level/all-packages.nix`
```
nix-build -A dra-cla
```
