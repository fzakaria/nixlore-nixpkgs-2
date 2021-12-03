From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python/update-python-libraries: enable updates when file contains many pnames
Date: Fri, 03 Dec 2021 18:24:30 +0000
Message-ID: <148489.c985734790@nixpkgs.nixlore.dev>
In-Reply-To: <148489@nixpkgs.nixlore.dev>
References: <148489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148489#issuecomment-985734790
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# faker uses "hash"
[10:23:51] jon@nixos ~/projects/nixpkgs (fix-update-python-libs-many-pnames)
$ ./maintainers/scripts/update-python-libraries pkgs/development/python-modules/faker
INFO:root:Updating packages...
INFO:root:Path /home/jon/projects/nixpkgs/pkgs/development/python-modules/faker/default.nix: updated faker from 9.3.1 to 9.9.0
INFO:root:Finished updating packages.
INFO:root:1 package(s) updated
[10:24:03] jon@nixos ~/projects/nixpkgs (fix-update-python-libs-many-pnames)

# pyjwt has PyJWT as the pname
$ ./maintainers/scripts/update-python-libraries pkgs/development/python-modules/pyjwt
INFO:root:Updating packages...
INFO:root:Path /home/jon/projects/nixpkgs/pkgs/development/python-modules/pyjwt/default.nix: updated pyjwt from 2.1.0 to 2.3.0
INFO:root:Finished updating packages.
INFO:root:1 package(s) updated
```
