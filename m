From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] smb3-foundry: init at 1.2
Date: Tue, 18 Jul 2023 00:54:12 +0000
Message-ID: <244023.rc1266053547@nixpkgs.nixlore.dev>
In-Reply-To: <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
References: <244023@nixpkgs.nixlore.dev> <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244023#discussion_r1266053547
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py65/default.nix b/pkgs/development/python-modules/py65/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace py65/tests/test_monitor.py \
> +          --replace "test_argv_rom" "dont_test_argv_rom" \
> +          --replace "test_argv_combination_rom_mpu" "dont_test_argv_combination_rom_mpu"
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
