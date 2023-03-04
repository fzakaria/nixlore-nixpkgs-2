From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata-go-d-plugin: 0.50.0 -> 0.51.2 + expose
Date: Sat, 04 Mar 2023 18:10:29 +0000
Message-ID: <218980.rc1125510165@nixpkgs.nixlore.dev>
In-Reply-To: <218980.patch.5b232943b609@nixpkgs.nixlore.dev>
References: <218980@nixpkgs.nixlore.dev> <218980.patch.5b232943b609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218980#discussion_r1125510165
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/go.d.plugin.nix b/pkgs/tools/system/netdata/go.d.plugin.nix
> @@ -1,16 +1,16 @@
>  { lib, fetchFromGitHub, buildGo119Module }:
>  buildGo119Module rec {
>    pname = "netdata-go.d.plugin";

```suggestion
  pname = "netdata-go-plugins";
```
