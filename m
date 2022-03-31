From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-wallpapers: init at 1.0
Date: Thu, 31 Mar 2022 15:01:54 +0000
Message-ID: <166269.rc839716852@nixpkgs.nixlore.dev>
In-Reply-To: <166269.patch.927d83e62fa3@nixpkgs.nixlore.dev>
References: <166269@nixpkgs.nixlore.dev> <166269.patch.927d83e62fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166269#discussion_r839716852
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/whitesur-wallpapers/default.nix b/pkgs/data/misc/whitesur-wallpapers/default.nix
> @@ -0,0 +1,35 @@
> +{ bash, fetchFromGitHub, lib, stdenvNoCC }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "WhiteSur-wallpapers";

```suggestion
  pname = "whitesur-wallpapers";
```
