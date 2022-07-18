From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Mon, 18 Jul 2022 10:17:52 +0000
Message-ID: <173681.rc923184053@nixpkgs.nixlore.dev>
In-Reply-To: <173681.patch.6ac3297217ab@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.patch.6ac3297217ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r923184053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, runtimeShell
> +, coreutils
> +}:
> +
> +buildGoModule rec {
> +  pname = "crc";
> +  version = "2.4.1";
> +  gitCommit = "6b954d4";

```suggestion
```
This must be manually updated which adds a bit of overhead. Since it is purely informational we can just hardcode it to ``v${version}``.
