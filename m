From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of extra-utils (in stage-1) fails
Date: Wed, 30 Nov 2022 19:24:59 +0000
Message-ID: <203780.c1332628246@nixpkgs.nixlore.dev>
In-Reply-To: <203780@nixpkgs.nixlore.dev>
References: <203780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203780#issuecomment-1332628246
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... the file is empty!

```
nixos-config on  main [!?] via ❄️  impure (shell) 
❯ file /nix/store/g13rzqqimgclvzb1414l8877k4qa7c9d-extra-utils/lib/libext2fs.so.2
/nix/store/g13rzqqimgclvzb1414l8877k4qa7c9d-extra-utils/lib/libext2fs.so.2: empty

nixos-config on  main [!?] via ❄️  impure (shell) 
❯ ls -l /nix/store/g13rzqqimgclvzb1414l8877k4qa7c9d-extra-utils/lib/libext2fs.so.2
-rwxr-xr-x 1 nixbld10 nixbld 0 Nov 30 19:23 /nix/store/g13rzqqimgclvzb1414l8877k4qa7c9d-extra-utils/lib/libext2fs.so.2
```
