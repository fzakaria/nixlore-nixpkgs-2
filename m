From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcmu-runner: init at unstable-2022-02-21
Date: Sun, 04 Sep 2022 18:24:31 +0000
Message-ID: <189734.rc962351566@nixpkgs.nixlore.dev>
In-Reply-To: <189734.patch.4572118db03a@nixpkgs.nixlore.dev>
References: <189734@nixpkgs.nixlore.dev> <189734.patch.4572118db03a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189734#discussion_r962351566
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tcmu-runner/default.nix b/pkgs/os-specific/linux/tcmu-runner/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, cephSupport ? true
> +, glusterSupport ? true
> +, systemdSupport ? true
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tcmu-runner";
> +  version = "1.5.5-unstable-2022";

```suggestion
  version = "unstable-2022-02-21";
```
