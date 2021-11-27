From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Sat, 27 Nov 2021 02:59:06 +0000
Message-ID: <146467.rc757733929@nixpkgs.nixlore.dev>
In-Reply-To: <146467.rc755537471@nixpkgs.nixlore.dev>
References: <146467@nixpkgs.nixlore.dev> <146467.rc755537471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467#discussion_r757733929
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam/test_chfn.py b/nixos/tests/pam/test_chfn.py
> @@ -0,0 +1,24 @@
> +expected_lines = {
> +    "account required pam_unix.so",
> +    "account sufficient /nix/store/wba7p4ks843gb8178vwi17vq11ngilfb-pam-krb5-4.10/lib/security/pam_krb5.so",

Perfect
