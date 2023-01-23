From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgmatic: expose backup frequency interval
Date: Mon, 23 Jan 2023 22:22:35 +0000
Message-ID: <208841.rc1084632120@nixpkgs.nixlore.dev>
In-Reply-To: <208841.patch.4bede238fb18@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev> <208841.patch.4bede238fb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841#discussion_r1084632120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
> @@ -33,12 +33,11 @@ python3Packages.buildPythonApplication rec {
> [...]
> -               $out/lib/systemd/system/borgmatic.service \
> -               --replace /root/.local/bin/borgmatic $out/bin/borgmatic \
> -               --replace systemd-inhibit ${systemd}/bin/systemd-inhibit \
> -               --replace sleep ${coreutils}/bin/sleep
> +                $out/lib/systemd/system/borgmatic.service \
> +                --replace /root/.local/bin/borgmatic $out/bin/borgmatic \
> +                --replace systemd-inhibit ${systemd}/bin/systemd-inhibit \
> +                --replace sleep ${coreutils}/bin/sleep

```suggestion
      $out/lib/systemd/system/borgmatic.service \
      --replace /root/.local/bin/borgmatic $out/bin/borgmatic \
      --replace systemd-inhibit ${systemd}/bin/systemd-inhibit \
      --replace sleep ${coreutils}/bin/sleep
```
