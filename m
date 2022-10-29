From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvme-cli: 2.1 -> 2.2.1 and libnvme: 1.1 -> 1.2
Date: Sat, 29 Oct 2022 22:51:50 +0000
Message-ID: <198471.c1296009977@nixpkgs.nixlore.dev>
In-Reply-To: <198471@nixpkgs.nixlore.dev>
References: <198471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198471#issuecomment-1296009977
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog says `libuuid` isn't necessary anymore, but this still fails to build for [and ofborg](https://logs.nix.ci/?key=nixos/nixpkgs.198471&attempt_id=cb012d11-46b7-4d91-ba05-bc52f92e8e5e) saying `fatal error: uuid/uuid.h: No such file or directory`.
