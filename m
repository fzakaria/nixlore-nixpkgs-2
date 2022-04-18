From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xivlauncher: init at 1.0.0.4
Date: Mon, 18 Apr 2022 22:55:49 +0000
Message-ID: <169121.c1101834209@nixpkgs.nixlore.dev>
In-Reply-To: <169121@nixpkgs.nixlore.dev>
References: <169121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169121#issuecomment-1101834209
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, that fixed the builds (excepting netcoredbg, which I think we can ignore for now)! However, XIVLauncher does not start up for me:

```
$ XIVLauncher.Core 
A fatal error was encountered. The library 'libhostpolicy.so' required to execute the application was not found in '/nix/store/0pprlpf1c588qwa8zsj88gvkvvd79qnm-dotnet-runtime-6.0.3'.
Failed to run as a self-contained app.
  - The application was run as a self-contained app because '/nix/store/4ffxzpkrjpbifx65cb5y5wpxwz5py4ny-XIVLauncher-1.0.0.1/lib/XIVLauncher/XIVLauncher.Core.runtimeconfig.json' did not specify a framework.
  - If this should be a framework-dependent app, specify the appropriate framework in '/nix/store/4ffxzpkrjpbifx65cb5y5wpxwz5py4ny-XIVLauncher-1.0.0.1/lib/XIVLauncher/XIVLauncher.Core.runtimeconfig.json'.
```
