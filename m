From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-unstable: 2.0.4 -> 2.1.0-rc1
Date: Tue, 06 Apr 2021 09:42:03 +0000
Message-ID: <118616.c813983354@nixpkgs.nixlore.dev>
In-Reply-To: <118616@nixpkgs.nixlore.dev>
References: <118616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118616#issuecomment-813983354
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Yep, it fails:
```
error: cycle detected in build of '/nix/store/bbz7s8ps672amx1rxw7p53a5yw84a1d6-zfs-user-2.1.0-rc1.drv' in the references of output 'lib' from output 'out' 
```
