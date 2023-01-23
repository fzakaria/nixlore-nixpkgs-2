From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgmatic: expose backup frequency interval
Date: Mon, 23 Jan 2023 22:24:20 +0000
Message-ID: <208841.rc1084633466@nixpkgs.nixlore.dev>
In-Reply-To: <208841.patch.4bede238fb18@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev> <208841.patch.4bede238fb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841#discussion_r1084633466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
> @@ -33,12 +33,11 @@ python3Packages.buildPythonApplication rec {
>        --bash <($out/bin/borgmatic --bash-completion)
> 
>      mkdir -p $out/lib/systemd/system
> -    cp sample/systemd/borgmatic.timer $out/lib/systemd/system/

Wouldn't this remove the timer completely and breaking the module?
