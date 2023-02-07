From: "dz0ny" <dz0ny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata-go.d.plugin: from 0.32.3 to 0.50.0
Date: Tue, 07 Feb 2023 11:33:25 +0000
Message-ID: <214337.rc1098540566@nixpkgs.nixlore.dev>
In-Reply-To: <214337.patch.ff167d8172c3@nixpkgs.nixlore.dev>
References: <214337@nixpkgs.nixlore.dev> <214337.patch.ff167d8172c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214337#discussion_r1098540566
X-GitHub-Login: dz0ny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/go.d.plugin.nix b/pkgs/tools/system/netdata/go.d.plugin.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {

```suggestion
buildGo119Module rec {
```
