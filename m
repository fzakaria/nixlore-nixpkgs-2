From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_{15,16,17}.lldb: broken, "ModuleNotFoundError: No module named 'lldb'"
Date: Wed, 20 Sep 2023 21:50:34 +0000
Message-ID: <166604.c1728473725@nixpkgs.nixlore.dev>
In-Reply-To: <166604@nixpkgs.nixlore.dev>
References: <166604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166604#issuecomment-1728473725
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not fixed
```
andy@ark ~> nixos-version
23.05.3580.5d017a8822e0 (Stoat)
andy@ark ~> nix-shell -p lldb_16

[nix-shell:~]$ lldb
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'lldb'
(lldb) 
```
