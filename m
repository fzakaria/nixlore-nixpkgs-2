From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Mon, 10 Oct 2022 02:32:32 +0000
Message-ID: <195082.rc990882596@nixpkgs.nixlore.dev>
In-Reply-To: <195082.patch.e12ac4127913@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.patch.e12ac4127913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r990882596
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-scheduler/default.nix b/pkgs/os-specific/linux/system76-scheduler/default.nix
> @@ -0,0 +1,34 @@
> +{ bcc, pkg-config, dbus, lib, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "system76-scheduler";
> +  version = "unstable-2022-10-05";
> +  src = fetchFromGitHub {

```suggestion

  src = fetchFromGitHub {
```
