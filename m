From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: generalize cache configuration
Date: Tue, 21 Mar 2023 07:04:40 +0000
Message-ID: <220656.rc1142958425@nixpkgs.nixlore.dev>
In-Reply-To: <220656.patch.adafbeff4ad0@nixpkgs.nixlore.dev>
References: <220656@nixpkgs.nixlore.dev> <220656.patch.adafbeff4ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220656#discussion_r1142958425
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
> @@ -129,8 +129,8 @@ import ./make-test-python.nix (
>  
>            # test that custompackage runs both `restic backup` and `restic check` with reasonable commandlines
>            "systemctl start restic-backups-custompackage.service",
> -          "grep 'backup .* /opt' /tmp/fake-restic.log",
> -          "grep 'check .* --some-check-option' /tmp/fake-restic.log",
> +          "grep 'backup.* /opt' /tmp/fake-restic.log",
> +          "grep 'check.* --some-check-option' /tmp/fake-restic.log",

why was this changed?
