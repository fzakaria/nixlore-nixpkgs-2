From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell: 7.1.4 -> 7.2.0
Date: Tue, 09 Nov 2021 18:43:50 +0000
Message-ID: <145207.c964431336@nixpkgs.nixlore.dev>
In-Reply-To: <145207@nixpkgs.nixlore.dev>
References: <145207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145207#issuecomment-964431336
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like linux has a new runtime dependency on `systemtap` now:

Build fails with:

```
autoPatchelfHook could not satisfy dependency liblttng-ust.so.0 wanted by /nix/store/x5znpnviwinda1sai7jp4c9x0a7srfax-powershell-7.2.0/share/powershell/libcoreclrtraceptprovider.so
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
````
