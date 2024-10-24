From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamd: init at 1.31
Date: Thu, 24 Oct 2024 06:41:53 +0000
Message-ID: <235680.rc1814361131@nixpkgs.nixlore.dev>
In-Reply-To: <235680.patch.039adb73fe94@nixpkgs.nixlore.dev>
References: <235680@nixpkgs.nixlore.dev> <235680.patch.039adb73fe94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235680#discussion_r1814361131
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/teamd/default.nix b/pkgs/tools/networking/teamd/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  libnl,
> +  jansson,
> +  pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "teamd";
> +  version = "1.31";

```suggestion
  version = "1.32";
```
