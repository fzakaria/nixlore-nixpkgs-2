From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-12-03
Date: Tue, 21 Dec 2021 18:18:06 +0000
Message-ID: <148396.c998994830@nixpkgs.nixlore.dev>
In-Reply-To: <148396@nixpkgs.nixlore.dev>
References: <148396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148396#issuecomment-998994830
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An issue with the build of mono6 https://hydra.nixos.org/build/161743572
```
Unhandled Exception:
System.IO.IOException: Disk full. Path /private/tmp/nix-build-mono-6.12.0.122.drv-0/mono-6.12.0.122/mcs/docs/netdocs.zip
  at System.IO.FileStream.Dispose (System.Boolean disposing) [0x000cb] in <b9a1c3dbecdb471d9e343f3992f640ab>:0 
  at System.IO.FileStream.Finalize () [0x00000] in <b9a1c3dbecdb471d9e343f3992f640ab>:0 
[ERROR] FATAL UNHANDLED EXCEPTION: System.IO.IOException: Disk full. Path /private/tmp/nix-build-mono-6.12.0.122.drv-0/mono-6.12.0.122/mcs/docs/netdocs.zip
  at System.IO.FileStream.Dispose (System.Boolean disposing) [0x000cb] in <b9a1c3dbecdb471d9e343f3992f640ab>:0 
  at System.IO.FileStream.Finalize () [0x00000] in <b9a1c3dbecdb471d9e343f3992f640ab>:0 
```
