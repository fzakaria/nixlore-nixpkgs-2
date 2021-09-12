From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-backup-extractor: init at 20210909062443-4c55371
Date: Sun, 12 Sep 2021 12:33:20 +0000
Message-ID: <137516.rc706831038@nixpkgs.nixlore.dev>
In-Reply-To: <137516.patch.d901e680b6a5@nixpkgs.nixlore.dev>
References: <137516@nixpkgs.nixlore.dev> <137516.patch.d901e680b6a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137516#discussion_r706831038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/android-backup-extractor/default.nix b/pkgs/tools/backup/android-backup-extractor/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "android-backup-extractor";
> +  version = "20210909062443-4c55371";
> +
> +  src = fetchurl {
> +    url = "https://github.com/nelenkov/${pname}/releases/download/${version}/abe.jar";

```suggestion
    url = "https://github.com/nelenkov/android-backup-extractor/releases/download/${version}/abe.jar";
```
