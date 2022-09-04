From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Zoned Storage libraries + helper executables
Date: Sun, 04 Sep 2022 10:35:30 +0000
Message-ID: <189672.rc962290071@nixpkgs.nixlore.dev>
In-Reply-To: <189672.patch.fc653b0ad678@nixpkgs.nixlore.dev>
References: <189672@nixpkgs.nixlore.dev> <189672.patch.fc653b0ad678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189672#discussion_r962290071
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnvme/default.nix b/pkgs/os-specific/linux/libnvme/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    patchShebangs .
> +  '';
> +
> +  doCheck = true;
> +
> +  outputs = ["out" "man"];
> +
> +  meta = {

Please do this for `meta`.
```suggestion
  meta = with lib; {
```
